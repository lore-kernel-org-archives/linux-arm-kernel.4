Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD12606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b4H4ysP1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hPdjgoVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WYckhGey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=; b=b4H4ysP1Ko5aTw
	oekwrwyiBZ41LiiThkWJyj0PWQ+oYEW2FaucSLtdANqqcpb5BcIORS5rnqUDo/YwqWtgWc5Q0f8sx
	2iWKdyY78kGQLhfOI+hfJUrorJPBXd7rpT5RFHsRJ0/YflS3Lp1mzZI3D0xVsxFrNbcEf5xpplNAS
	0W7KiJKrrARgax4R1Fx16hBmklxzOiMtADTlFv0yMUgFgI/RQxrWajx8357c3sv5c3TqQ1iUz2s3j
	TTS7/4H0lhx4shN5cGuyOb/Ze11uulHc0C+X6QBfEhrywATPZgCB0L1A8I0clRm9xu3ddH17NTi56
	bm6elqheaKCIefwCPeLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIgW-00000009ULu-0VCD;
	Tue, 15 Dec 2026 02:54:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIgT-00000009ULT-23Mt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 02:54:34 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6hmr3178994
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=; b=hPdjgoVp9nVsGxRo
	GDo5reW2gqZoNlx04J9XXjB+YG7HWi53pW68/9kVGF0MAQdEPvkIFNfC+zgASgle
	RO1DTPGDteBsNQmRudf9utSRgqUxuiWLT7vy9iGx1z8AnpxqtBU+hqmvwkMTIFeV
	wtZWiSsdSwlk77CENCQR9F2RiWAig2L39CC2Y1OJGeHN6eu+erB0k8iP66/sgUbi
	7Ti34wznM02xS8AAhhf/bglFRmGBjvr1nQ2225s1PUnf+NRxDlvbPkHT/EHhszHX
	JnLFRMKMM6eQhCJeSN1CdKX/SFlZZLhZC4EpoxdNaN1N1WzpmNzKrWdU1AOqFLOK
	BT5vfw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98bpmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:54:32 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so273009a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 18:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303272; x=1797908072; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=WYckhGey0x1TuWi+oCNna9v9rE++2zW0PpKUWfNq8/E4nogwEUWbI/qj8FCOpCuXDB
         UIhXH97AdRht3qzQKM5Jh944EZLjs/qVZ4DbZaY0a8BHQw4zuNK86r1iQawziI9KrqDQ
         Wq7AvOA0vFK+sKZxY2ua78AOWMTCH8LN/VUYqQNWepo7sandkiqy/wIhejN33+jwQW41
         Z6RKDNdXfhaKAzSbPuUPkdEMn1MV7fJuUDNbjNrHj4NOCCDagJ6VuXSvr7Hn7RA+2DTa
         pBahfBhc3fbxKGGiCYU8iGQrMGAi/Mp3+sL5IqA4OcX9T/aWUQqcOMAB4Ummp++ysN8L
         2Oew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303272; x=1797908072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=J5uhA3vQ8CrjfjOFNQdAaRXP3oWLqoOw4tZJj2OlUY4fSEML7DM25SDkzo1oieb01G
         YWxpB6RsMhXSSwXV4oOt35CjtwwSanq1B6QvDj//sOHMDoQ1UMhHrTsBBcgF8gLyAVkn
         COsyI4A0qetyvbLvn7C9HYFgv9EHS+3s9EKYhGLXrMIb9Gt6jlzAKkJjr7f8zgI5F4tt
         8sZ20GfpNyfs/FJ44RBpkulABV4eIfuDmWY+cyAJIgwqU0R0E3ls7M6KUo3PPOuwB6aZ
         g17zdaYH6tX70XoJ4p71ZXeuh25abf3Xgt3c+h/nsAdcPdydqo5EpS4pl0b1Fp8dznoJ
         H07w==
X-Forwarded-Encrypted: i=1; AL+hErGTyRdCM3vL3O8pUE/4c22J4XickasTH7d5ZWWbT2mMlIUudiCr8nAsAyauoA3JZTKF1eBU+HDacvw9kNCACWZR@lists.infradead.org
X-Gm-Message-State: AB4q+uGFF18FR5THKq/Az13D+ErMw1Pkx5O7tZ8v0oB3T9Q89pU61Pl4
	S9y5cdMKVzLR4E2qH+7pAuNSWqHs2GqtDBukuOURglVaASZgO3MS+aPxqGSn77D0a41K2Hz7N/x
	QJFGqs3NwyWP+s0myfFlQPyabHkmQ0wwqj+hw0qTyCt2dXkXyrcz3Voz48ByxnR0A6oCQG2oz78
	fWLw==
X-Gm-Gg: AZFdTZdQfFnbXhepbv6lCe08bmWz1XYL1d8D1V7o+zMKA08J3VepdrmWN8Y35oGMhO+
	u0HT95qShiX9Q9xTKyRaCg9wmSvoCnfdIjvyOX5h4lljrcliwLCpfHmjYmWoyZi5uxPA/4rOFNB
	YeXr3CcZLaNR/7h/1WMQLl/PbcMKlXX4daICoMaCyaeL/iV21jLrqBigCCCMANwzNOKLEJQekce
	r24xjAMIl4/eP0FQu6oFTdpG6GPgQin6uaPcqRKAkSaBmvLJGDg9zdB+9byiFkRfcE06v1Ma1vZ
	tIsifXhV8S517azSIEzcO0F8f+itX7aBnmqN4sfm3rrbYdDRQUqEjVe9GQfxBlsAnHHNhzmZ9Ze
	bs+pyMbG74Ue2xle0gfRp00qtY1DoeMN+oltQ9NiDg1L92+cl8XShZ5/FKWQP67cV6k+pz/Vpvj
	cO3Kj3GrgWYqcyr0d8IAb5bdI=
X-Received: by 2002:a17:90b:580e:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9314974a4mr696299a91.29.1797303272236;
        Mon, 14 Dec 2026 18:54:32 -0800 (PST)
X-Received: by 2002:a17:90b:580e:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9314974a4mr696275a91.29.1797303271491;
        Mon, 14 Dec 2026 18:54:31 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934a153aasm715123a91.1.2026.12.14.18.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:54:31 -0800 (PST)
Message-ID: <8c7cc54a-1c8e-4848-9bdc-29c3a0b0015b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:54:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 7/7] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        Yin Li <yin.li@oss.qualcomm.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-7-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204889@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20abe8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RBFpwuCq0pBYVnijJb0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: yy8N6OwU_WPCNFiuTP-rwB1BbvaI-Nt9
X-Proofpoint-ORIG-GUID: yy8N6OwU_WPCNFiuTP-rwB1BbvaI-Nt9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX9wYSqLhSXH67
 7e1mHbT8NgZHBF+Eun5/m5A2XGFyt3YjY+/6Xm2PMXcq9YyEeGbkb/VzuMoY4hCXj+Ft1gMYWoO
 gT37mpO9USBvyxC7EUViMbJ2Ybr6abWBdWPHcO6rmX3wjq2+BaR4tLIHAsTqJ2vLgPZuEQ24yy+
 8aYwdziq6r8kbaNZu+9Q9b6mpH+aJ7scFg1KTFk0jow5K61AV3i1KMXiApoB12egjnAjmEwMInj
 k3tgpn6Zj1kY0zDlmdHoWlFh7G+D/KQ6hnNoI2fCZwiP747bSRt2BUxZVgKIA3GidWoVqjR/upD
 kwOAWW9xqXBALQE0uTqFM/fklXNCsv0wL588/oggv5ihG4DtE51eIq9bx1RXtn3PQTBe128w43j
 MWkFJU8EV0QzJKN792AcWGLiC4rJE5wOZFkrMEemZO4FHjUCRIF9Lp5s4N2FgJLu63obsdpwUJY
 1jwe9wpKWZAhyxDnyTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX1XRPndekNFCV
 vYkgdTC9un+CYmQUZOu+RnUUVtjflwo5KXBgm2s52vt0GlaaAjgsy0GhGRK8G88fTzqSRhbnbcV
 AUUYBSIYI/8ioF7A0UzIk4+Bg7qv+E0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_185433_546695_5B48D4D9 
X-CRM114-Status: GOOD (  20.26  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/9/2026 7:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: nord: undocumented qcom,nord-l2-cache
>    compatible string
> --
> 

The v6 adds a dedicated Devicetree binding for "qcom,nord-l2-cache" 
before the Nord DTS patch. The binding documents the MMIO window and 
address translation and references the generic Arm MPAM MSC binding for 
the msc@0 child node.

The v6 DTS patch also moves reg and ranges immediately after compatible
in all three L2 cache nodes.

Thanks,
Yin


> commit 945c2648afac411c203b55a624505e915359df08
> Author: Yin Li <yin.li@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> 
> This commit moves the L2 cache nodes out of the CPU nodes to the root node
> and adds child MPAM MSC device nodes under each L2 cache.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index fdbe290350ddd..285c6a3e5cb7d 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> 
> [ ... ]
> 
>> @@ -907,6 +889,60 @@ dump_mem: mem-dump-region {
>>   		};
>>   	};
>>   
>> +	l2_0: cache@19870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x19870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x19870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_10000: cache@1a870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1a870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1a870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_20000: cache@1b870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1b870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1b870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
> 
> [Severity: Low]
> Is a Devicetree binding schema missing for "qcom,nord-l2-cache"?
> 
> "qcom,nord-l2-cache" is not documented under
> Documentation/devicetree/bindings/, and the generic schemas/cache.yaml in
> dtschema only matches const "cache" with additionalProperties: false, which
> rejects reg, ranges, #address-cells, #size-cells, and the child msc@0 node.
> As a result, both checkpatch.pl and make dtbs_check fail validation on the
> l2_0, l2_10000, and l2_20000 nodes.
> 
> Also, per Documentation/devicetree/bindings/dts-coding-style.rst, reg and
> ranges should be placed immediately after compatible, before cache-level,
> cache-unified, and cache-size.
> 

-- 
Thx and BRs,
Yin


