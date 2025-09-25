<<<<<<< HEAD   (fb610e5195233747bacd1f6e97bb7f4062eac494 [border-agent] add 'rv' key to MeshCoP TXT data (#11504))
||||||| BASE   (9ff0f8834e5a869eeee942619cb0408d3f82c876 [meshcop] fix the build when Border Agent ID is disabled (#1)
#
#  Copyright (c) 2021, The OpenThread Authors.
#  All rights reserved.
#
#  Redistribution and use in source and binary forms, with or without
#  modification, are permitted provided that the following conditions are met:
#  1. Redistributions of source code must retain the above copyright
#     notice, this list of conditions and the following disclaimer.
#  2. Redistributions in binary form must reproduce the above copyright
#     notice, this list of conditions and the following disclaimer in the
#     documentation and/or other materials provided with the distribution.
#  3. Neither the name of the copyright holder nor the
#     names of its contributors may be used to endorse or promote products
#     derived from this software without specific prior written permission.
#
#  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
#  ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
#  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
#  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
#  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
#  INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
#  CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
#  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
#  POSSIBILITY OF SUCH DAMAGE.
#

add_executable(ot-cli-radio
    cli_uart.cpp
    main.c
)

target_include_directories(ot-cli-radio PRIVATE ${COMMON_INCLUDES})

if(NOT DEFINED OT_PLATFORM_LIB_RCP)
    set(OT_PLATFORM_LIB_RCP ${OT_PLATFORM_LIB})
endif()

if(NOT DEFINED OT_MBEDTLS_RCP)
    set(OT_MBEDTLS_RCP ${OT_MBEDTLS})
endif()

target_link_libraries(ot-cli-radio PRIVATE
    openthread-cli-radio
    ${OT_PLATFORM_LIB_RCP}
    openthread-radio-cli
    ${OT_PLATFORM_LIB_RCP}
    openthread-cli-radio
    ${OT_MBEDTLS_RCP}
    ot-config-radio
    ot-config
)

if(OT_LINKER_MAP)
    if("${CMAKE_CXX_COMPILER_ID}" MATCHES "AppleClang")
        target_link_libraries(ot-cli-radio PRIVATE -Wl,-map,ot-cli-radio.map)
    else()
        target_link_libraries(ot-cli-radio PRIVATE -Wl,-Map=ot-cli-radio.map)
    endif()
endif()

install(TARGETS ot-cli-radio
    DESTINATION bin
)
=======
#
#  Copyright (c) 2021, The OpenThread Authors.
#  All rights reserved.
#
#  Redistribution and use in source and binary forms, with or without
#  modification, are permitted provided that the following conditions are met:
#  1. Redistributions of source code must retain the above copyright
#     notice, this list of conditions and the following disclaimer.
#  2. Redistributions in binary form must reproduce the above copyright
#     notice, this list of conditions and the following disclaimer in the
#     documentation and/or other materials provided with the distribution.
#  3. Neither the name of the copyright holder nor the
#     names of its contributors may be used to endorse or promote products
#     derived from this software without specific prior written permission.
#
#  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
#  ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
#  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
#  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
#  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
#  INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
#  CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
#  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
#  POSSIBILITY OF SUCH DAMAGE.
#

add_executable(ot-cli-radio
    cli_uart.cpp
    main.c
)

target_include_directories(ot-cli-radio PRIVATE ${COMMON_INCLUDES})

target_compile_definitions(ot-cli-radio
    PRIVATE
        OPENTHREAD_FTD=0
        OPENTHREAD_MTD=0
        OPENTHREAD_RADIO=1
)

if(NOT DEFINED OT_PLATFORM_LIB_RCP)
    set(OT_PLATFORM_LIB_RCP ${OT_PLATFORM_LIB})
endif()

if(NOT DEFINED OT_MBEDTLS_RCP)
    set(OT_MBEDTLS_RCP ${OT_MBEDTLS})
endif()

target_link_libraries(ot-cli-radio PRIVATE
    openthread-cli-radio
    ${OT_PLATFORM_LIB_RCP}
    openthread-radio-cli
    ${OT_PLATFORM_LIB_RCP}
    openthread-cli-radio
    ${OT_MBEDTLS_RCP}
    ot-config-radio
    ot-config
)

if(OT_LINKER_MAP)
    if("${CMAKE_CXX_COMPILER_ID}" MATCHES "AppleClang")
        target_link_libraries(ot-cli-radio PRIVATE -Wl,-map,ot-cli-radio.map)
    else()
        target_link_libraries(ot-cli-radio PRIVATE -Wl,-Map=ot-cli-radio.map)
    endif()
endif()

install(TARGETS ot-cli-radio
    DESTINATION bin
)
>>>>>>> BRANCH (fb6fa2002a13c284bf6aeb899efd1a2dca4ba08f [br-tracker] initialize `aMinAge` to `uint32_t::kMax` (#1196)
