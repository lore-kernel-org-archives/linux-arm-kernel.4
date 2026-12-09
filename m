Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D488C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 01:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nzwo95fw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxZTGWrn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jMARNXV/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=; b=nzwo95fwRj3IcA
	43YJ5YeTLS7ucRfx5Rwzdx6WPrfyBHBXbqjKsBlp5cBp+ZgjtwqoY+lZbiPc2RPONMvKVtpy/lMOf
	8k3/Z0ZFtdzk4V0MJCfW7LEx2crb9YcpOt9PmTtdnwFgpCghk8eCqExAcEriTZG7aR9O91EnccDWt
	lhUelwjCOmyd4hFzGCn5EPHfuSRo/3eRhuL8KLaLEhNlg2n0mee5aqqoJT1KiwiErRafn1pNZm81I
	XGtgFNS6rJOfwnZNJkcGiFaLuvZbzuqezg1imNYPETBTVnBUcNWUKwjcwcqWFpwXiJ84HBZP/OaI+
	vimbWkLbtI+CJgEteGBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6FX-0000000AfAy-2iL3;
	Wed, 09 Dec 2026 01:13:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6FT-0000000AfAR-3uS1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 01:13:37 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk0eu495293
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 01:13:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=; b=jxZTGWrnCtTyIzW+
	sOdPyLTOG5bdVdIRu+GyVAE5wES75ZFQCgU+V+eC0mzWfU0MOYkNxpGUkiL8rv3K
	xgPBoBPI8UgtXXkEBpEL7hjh77LTOFKWxIVGuc+Gpb2Qazf5K95i7gy4zHD/J77R
	WU6QAPX08GBpjPvNIPbRG68zrCc1qDgMGbJ+56sRz6sBHgpzZFPjn8HqcF5YqXbm
	dpJmaCrGz2JruCtRE9Y1lqNy4Q9HA5KlSxQmzs0o8eid/AFuwF8Iet3SZ8mthQwu
	pzfYX0P21DLHH1GVDVfcrFUW3dNIAHvkxTyVf+GfvDmBkPikHn+mcuSbf3hGjlmo
	OVWCIA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j2tkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:13:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so2812975ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 17:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778812; x=1797383612; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=jMARNXV/P8vxpYhBP9Yf4SLai9FgFwo1D3GEj62aZOHVN3VVY7WTxQFcGOamQ72vHh
         /4LLyLoWFnpzQdjBFnrhqUDw8Oc6PTchx1Ouq1EoAf7fGeMyHpY18BzIJGJskN6g17bM
         tFGeNl3BzeKihB9zqqn6t0WRF4RHPxe/HKkWpxsFm6DP5C6LC91rkHA71RN8qQBYZjs2
         V2siCqtQFpIQBuNAlILgTp9fYT9qg+lvgt7lFloctxTdm8PBXSkFsdhl3ehFFHdKW+GM
         WkZP4x0xfIfT9NFKu7cL5bk08Q5gSdpexs6ZBm7QiHPsTBmwgcQKqV8KAL4Jd8H4StII
         YuCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778812; x=1797383612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=grbcnO4Cho57PjpDXB+Mddp2gudMyas0yQRtccC8CyqQ9mqWEW/IKoJwAs5rly8jYn
         01bQ/v4PpmYCTqB8OrQsjKCx9dahEk9k0zmUuiq+w1AMbYnuwGtu/ZTodHhiUO2nZGPZ
         bczxAawFfHGjXEGfWnpV9W0+Bw+LcsZC81FiLVWtRDfguDJOs8+S1PeDtgmIAADiI3n3
         yKvv62Z4Bw/zKhuTdB1J7l+d666WZ+MRlPUzOAEDk+85gMP1ldUlzJVGCpT6138nEPf9
         VY/QSEJ1YUvlDErlQWWI7sdZu76ugFfPR16nZszaPdGAwcAh8C+ycmSPEtj3PQr4V114
         D4Ng==
X-Forwarded-Encrypted: i=1; AL+hErGZcOoGilgjGqW2ohBySzvH6jHUgQWsvzwahNzA9vervDWnch0JLovlYosamsv8zc++mEvzDbUoSFXewyKK/7jz@lists.infradead.org
X-Gm-Message-State: AB4q+uEdL8Gg6S5sOhESZEL/GcrfQb7UDvMHqMpu/M896PE67RmRmOrU
	YS3aXHdFw9a4cFX7zSPBy4a5QBMIzBulrBIRekzrYEnDeayVJMTcrph1sk0syB8pJ+8NtXV0jTF
	YDP7n6Xw1xpeUz3qvq76FF+KjyDkkt0BWBNkF3YlHxtna88bEWXBUxIydx42EpTZseDCm56/3kU
	jQnw==
X-Gm-Gg: AZFdTZepKHmb/NJEP8vHd89W989aOy4h3UsX9el+W+BoJ+pfOxFPevbwzviM0rBYUB9
	Pt7hW33UyCjC57Cz6ca8sXe7r5+xM5rnvP/iWoFK06juzmKV1pG2rULzrI27ApbybRedFTdRe0L
	VMbV/KP8NhlGaP+fpA4vpi+tOkuGX2ObSbQBSc+DSyPT3T1lTQ4oQ2iixG52QiATXkcFnv0nmkU
	wg4KOiJK4yuP4K0h9xqHu7GYKk/C+jG/LOHI1QPg3vFZ3/GeEprkey2alatmpQyRnJboSXDrpJZ
	09OVKODxxE035qPbuTYx7Fp8zZ7Zpn/LqCMCKbwhqT7ZcJa/rBSbn7uPX4yn7OeqWYCQ2eIIjnw
	lZh7tbseDF4kZB+LI8Sn5HN80IvYv/VYYx0aRsV/5U3J5lS4Suyj5ysyjCssaNxZYMmFs
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921455ad.61.1796778812560;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921225ad.61.1796778812133;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f66a0sm4353065ad.65.2026.12.08.17.13.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:13:31 -0800 (PST)
Message-ID: <fa5b83d6-0d9d-4bcc-b0b1-c4d18b5cda21@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:13:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
To: Rob Herring <robh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
 <20261208141734.GA3785387-robh@kernel.org>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261208141734.GA3785387-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: EPtq4iGV5wnQA0wOiUi8fW5hVAFFVVBN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX03P5LM88ZaYf
 3U4SQFJig33RR/5A78dDE4e6VoC6VrWRlhxewyVWGgwddGZNjMDpeA+9txMD4cKs6/DSXW9f+o+
 Vhro/uIVIda1KXSRDrcDYUT9/QwKPJzrhSvcCRIsdMSq8dhIrjCsF3imzXJrigS6N40wQcv2Kzd
 DP35eQFFApjGTCOjcmuYQ+eXff/lHnBv1H4d8G6rqHFkjomQCa22a5xwqcu8u3gZ4MSh0yYORec
 tNjljgT0DsVfw+4fN90Fnu4xtaHeWfOslwKup4Z+Vvr/tmxTqrM9SPrl1Pr6ifz02H0mwwo8l6l
 PWKyM4/IMV4Z7W9NE7G4Fw8WlDSocj2rCokZ/jBkFXYbcfdbbZeRCxOSL9gaxPe6f+7A/zmr45+
 h5VLpYf3txLDYA9MvuBo7TFE7W/xDx/wctaYae+hnNzLKjFvLkiHBxbbb6O166hFepoRoIX6SPO
 VPs+XEzDyft/i36Wvqw==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18ab3d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=c3QgR8uPNum78HvK2d8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: EPtq4iGV5wnQA0wOiUi8fW5hVAFFVVBN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX/RNV9NjB/KGn
 +hlA5dyizgHUmnrPk0yJ6EgeAvVR/wzhIi+6JktRGKt/ca2dNYuwKvE0wcM3YE1XRjMZQLtNGFm
 PQsmBRIp5WFIWlCYpIHP7BlqOqKZhUs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090004
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_171335_989496_8EB9CE03 
X-CRM114-Status: GOOD (  21.90  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/2026 10:17 PM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 03:11:33PM +0800, Jie Gan wrote:
>> On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
>> (STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
>> registers are only accessible from the QECP, which configures, enables
>> and disables the STM on request of the operating system. The stimulus
>> ports remain accessible to the operating system for writing trace data.
>>
>> Add a binding for this STM. Both the control register region and the
>> stimulus port region are described, as for the generic CoreSight STM.
>> The control registers are only accessible from the QECP, whose firmware
>> identifies the STM by their base address. The firmware service used to
>> control the STM is fixed for each SoC, so it is implied by the SoC
>> specific compatible rather than described in the devicetree.
>>
>> The Maili STM is compatible with the Hawi one and uses the Hawi
>> compatible as fallback.
>>
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
>>   1 file changed, 76 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> new file mode 100644
>> index 000000000000..1461ee294739
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> @@ -0,0 +1,76 @@
>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm QECP owned CoreSight STM
>> +
>> +maintainers:
>> +  - Jie Gan <jie.gan@oss.qualcomm.com>
>> +
>> +description: |
>> +  The System Trace Macrocell (STM) is a CoreSight trace source for software
>> +  instrumentation, made up of memory mapped writes to its stimulus ports.
>> +
>> +  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
>> +  Co-Processor (QECP). Its control registers are only accessible from the
>> +  QECP, which configures, enables and disables the STM on request of the
>> +  operating system. The stimulus ports remain accessible to the operating
>> +  system for writing trace data.
>> +
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: qcom,hawi-qecp-stm
>> +      - items:
>> +          - enum:
>> +              - qcom,maili-qecp-stm
>> +          - const: qcom,hawi-qecp-stm
>> +
>> +  reg:
>> +    items:
>> +      - description:
>> +          STM control register region. The registers are only accessible
>> +          from the QECP.
>> +      - description: STM stimulus port region.
>> +
>> +  reg-names:
>> +    items:
>> +      - const: stm-base
>> +      - const: stm-stimulus-base
> 
> 'stm' and 'base' are redundant. Perhaps 'ctrl' and 'stimulus'.

Thanks for the comment, Will update it in next version.

Jie



