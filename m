Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE32606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFQx9Vw5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSImWvm6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=PFQx9Vw51y4hE8
	ao36wk70eC+DNABVdb3ADRT0cV0QGgtpSX6lXlxxlG0iVRiCFxGEwrggdaWkaNzsI/YgUKK3wIEg3
	8eiHykQzIvq9ICDqr9G+s+WfwToiJ/TMk+3S5a7DplxPby03oBpZ4+WDoFHRf4pV2aRlLpSE+wywI
	gEPsH35XWOKgYZ9r1jn7HoDcmmyenNXtN2uYyd+mSLsQbaZbb4hTrPQ4g/2oBE++QL3jLv7/Ie7s/
	uhpoQP/wAD+6KP8kOkGrW0pYLNAOC0ZGuoB8XBj2ainiKIPbHxOhs6BEewlZzuFG+rpSPVwe5RP48
	f5bUYKojjqL2s7qYEhgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXpb-00000002YAc-1R2M;
	Fri, 18 Dec 2026 13:17:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXpY-00000002Y9R-11rf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:17:06 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3I93235880
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=DW2E7UfjW5Las4I/
	HTCUkvFr576TXAXD1cQ1bpwwg6uC4inM3wkrScM3fhofJscM9DU1wFFn2rwuv11h
	rs1v04pQBstgDAzHXU9mEvx6VFGO6sw8zc8FcAdIjnqjkW6/kEnpr84HTnLLTpL6
	7+V049q8DafDCvXkD4vOLFDMTQNKXGkNjcTPBeDwKPNmhmR6V3FqxihgxjS4bNMo
	KMWwsTCQkuzDG7R/zwJtJYvVCWW/8qviKUBuSoCKlPWmCykPPBpDoIf1EJZxgCuz
	ds2KpYAWa2lj5z3DzqP1TWiOBucgKn9glavMDAbBkiLWigU/f3/Dg2D3L3p7jq7v
	uOqV8Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygqrb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:17:02 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so133908e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 05:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599822; x=1798204622; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=CSImWvm6PHovZ4zew2yCN7baGjqts7ErW60xj5cZVffC1AYLS634wkwmw63FfiwPJW
         Np70DajaJqGiMP3KuwipRpEqup6WNeQ/rNrKjb4tiSfMW/t9bkMKfUllaJ4adxQUG3Vm
         YjDTIgFZwEJK61gaOp7BQ1fiORSnan0pqlf53cG8Xu4lOqqs6iT/Exrc7n5ptTyP45pL
         QslKgQS6PMrdEiust2WQayOGKmK0+hy/IFdL/VO+tT/VmheNeCQu9mpHMXSo3rBjcrVG
         39+6Jy8XU69qzIWvfmzSEOb/ZiZG3Mtd5L6gARCIMLxdw6K+FH0i1dTuAlGQ7la9FYMo
         QEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599822; x=1798204622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=IZss2UA4yk2U01jvZfojvU1nKgL6QvdBppVLdHPV0zpErRtKK3m6gi/sfPW//vSSD7
         y38GibXUBh7up14S7w6GNQXNtjzNAm1xb3ZGggGpBCgb3U4YNbh8FP9IC5Dc3clhsMqd
         RLIUKPn5kSNRoqxS//S9LVSTEf70LZr4sDGZgfGwnPtBryYSHCdgO0f5rOS4IB2Z38/l
         l5F4uuogC4ni00XqfgxHISan/gGJ/Y6C0RoPnP6aBgQV/NXdJNRUJqDMceWCi7fjq5tq
         JT3xWId2VGgHMGcYf9k/XU866Q+j/77AKG9+6nXs+MAJXGuw2Mkz2hMCsddlqwZWU/AV
         2wCg==
X-Forwarded-Encrypted: i=1; AL+hErGutirCx+bT+8L/USWi06cj92NO8Cyo8UbgzKjpwLL7Ns+Gi+/acl2aLUHRjFCnD/qfK9ze+XgBucn03I6/l6lr@lists.infradead.org
X-Gm-Message-State: AB4q+uE4FBNwtkB+ZTpD7wdCK7KAG7uzrBgbDAF/j/1N8wEbvDA3FbxF
	ihraGjoHzQaOK3udX/FwZ6Hf8Ja9SF/U/WusmIQQs/sb/ZbzzKGQtIQGhD9l2v0G1DpUT6BlmjR
	qZ4i7rbQ6/gqsx+hvakN6KWWLlTUwsqqG14TDP74KuGMDzdtkDQJET/RQj/ENgZl7L8ZCFMU3T7
	K7GQ==
X-Gm-Gg: AZFdTZdEPmDbSHqOxMcMTPan931AG7mBBCREZCg2A0K+zVtphMA3hxXoAkqpJEO5pu/
	3ZQF0ltlUMPDWEDWoLUpF3SnF9ESyIg7zppTBX0xF0aTOfCzin5Vsn4zQ+x42B3AUknrCqPUunM
	lBxbx3+1DHSyF5DWy1bfeTS46MnmV9eDDde/ecuN63NjGBHLC8NWfEd199SB7GdjKCmUprn+m1h
	mQMOBE7cda0yiqCbezhrnSv8xLf7vq+3wpRSWL7kGz84Yk9l56lbPZbThndyVRblciIfl8wHjT8
	WH7n2xKOTRXe3E6ncwHelvQZUzNhGDbRRlHt34C/trlZU6yjk2oeA0l5tlEW7x30TA836mQ6qCv
	XjIk9bZHkuqApdpZtxCVsDVh82uCr/mnN2ktjNyHnzNyR48c+ErzWnOOryYHX6E9JinrCcRB9wT
	7QA84ncg==
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632996e0c.2.1797599822056;
        Fri, 18 Dec 2026 05:17:02 -0800 (PST)
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632942e0c.2.1797599821507;
        Fri, 18 Dec 2026 05:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm262393666b.54.2026.12.18.05.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:17:00 -0800 (PST)
Message-ID: <abb0f816-c827-4734-92d6-40fe7b28558b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:16:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: opsRZYT_Z36W0jYkU-anw8RhDHRp5Y8J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX7kInc5OSwlQB
 CkRX0zqzkEQ8NeRPvE9ryKPn1xuVdtNFNq47AB8et1ABDiiXiOp5bzQYVOaVDepRl/t2as9Sx9w
 6lGlLWqDMeUqoYlP/hz9duJhn4iJaGL0wsDOdgCkJEg7MT3MqL7eiapMhIKbiKkh2XhBdgOMQzV
 aonGx1BFb+cnA27882sDMZahASx7vajsCC/Oe0KfxGOiU5Vr+OQx3aFRZMeMhKLFqvll6+UYdkA
 KuVUv/c+8Z4Iwxh3wRNgcEwSMRryftLt0GbLZdAebwUlOuWylDVya9veu0P2ySlmClAPq+/1w1V
 AeviOGn7cuK7PPmf0Cc/J6NqRYOrlK9kCCJi7TqoOdJAI59DBKOAG/X1BjPhvQ+e9X4ix68sZgE
 rJ43/F7w/slFV/XMSA3JxUb1JMprnUQjY7crJKfjQC2d/95xZWMUStvthd5QVB09r0iWEY05lS6
 2/e/cHi7uMommvhagjw==
X-Proofpoint-ORIG-GUID: opsRZYT_Z36W0jYkU-anw8RhDHRp5Y8J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXysQHTeJeDCvu
 DsWel6oaSCueLQAU9KOCHEfpls5aOu5g047Th/5cq8ky7O9D0LO+FVFc2UfXtElHnQuhnyWlXs4
 LXoXFrnGmI/CEgZjHGQzFkohVngrq/Q=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25324e cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=qMWoSTNsDcoQiBdHuD8A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_051704_394606_C6377AA5 
X-CRM114-Status: GOOD (  13.58  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree description for the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +		tsens0: thermal-sensor@c271000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;

Sashiko suggests we should wire these up to the wakeup-capable
PDC interrupts: 26 for tsens0 uplow and 27 for tsens1 uplow

> +			interrupt-names = "uplow", "critical";
> +			#thermal-sensor-cells = <1>;
> +			#qcom,sensors = <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;

Please use '0x0' instead of '0' for reg

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

