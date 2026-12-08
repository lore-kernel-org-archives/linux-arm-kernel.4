Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C7D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1tI7rZlq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inHQiUuA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FuP+jrLf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=; b=1tI7rZlqPmL3TtciN7TbCy2z09
	v4aVKdXrZzpcSxF03KOVlSgkNgs3Gmr+2p8GlFdW7la4pDvsYyRt3H02/o3xNsW/aFwGph+ugsxvp
	ZJ6CqoViqflHSBwEdwaqqH9IOjpF6tRn2yChKyWEMu083+9QrX52YAXQtVwH7yC71FxCsA5sTz/PT
	YcPk6TQtfb0CTOLSBG2JpPvyGdugg7UZN+3ptwovm71v/bEYAwPqNvhyEVEAFBtt2AcqpMFoXl/RL
	bkWdfDqg4ZuInGci8wpCbSWGgcD8Ls+lkbhCr1QQY2Zr9E6fFcck9KsTDw/AV/iZDKeQh0GREGElC
	fhLNd7og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasLp-00000008kbX-3CIk;
	Tue, 08 Dec 2026 10:23:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasLn-00000008kax-0Vxk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:23:12 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85whbp1775830
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 10:23:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cAsKw/EuUH6XP5H37aMlhEq0
	CAcyS4+vL8G4rJyPymU=; b=inHQiUuANYyL+kYM3xMVGQ6EVyGKNjwRaRmx6MJH
	joqFKhgFOQyYGB7yrSHTHO7AsnLQhnATLygqit27A+MDcZNGyCLXud4GMgbiOs9B
	RDq+TLoixyUBViXwFOm/snze6DC7BySfTcX0U4lDHE39OGQz2z/bUEDoh6D29sVN
	WHiK7qvULV02a/ZNp7G6PnlEy0HMRTtyR7qgKSFOpjdlZ5wHisvXHVCQqAr+ngKb
	6AKSeYFUIF7P4K+1E6IfGfXTQC5sR1Mwk4+NDb+zPsj+OHcRB0BV6csZtOkoM4TZ
	cuHGaybZ9g+5aauRRxZPFJrIDjhmEuiHTWRDg3PoqSyHrw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmanry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:23:10 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso3181282241.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725389; x=1797330189; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
        b=FuP+jrLfZO1BqAHyVBj6VjM9+Z2rx2z+fdU3xKAw1cbv6cs/LXsB9r6YoPh8soVmAi
         4fMgAf6GOQn0cY9uUUnDbB1pa92ZAgqIl1PoPa3lC4OtXAU/sCBw1uXs86rl+nJnycvt
         PbUhotDtRBZhB+J9jGHxs24LdF06pDuRgChZI9lf3JsM1KltSO1ah/5YrU4RnGt7DAxe
         Nl/GM3MGSJWBgNTct947Q60DaAzUdvGK1aTuPcvvE6kPCbbj8zjCIf6XU4hBKEw0VPQA
         9P+tA2A/w+3jc7M2Et/AS8EeEzCWbH4ovb1aTdg7ev9GHYWQboS094qmzipxushgQJNw
         /RIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725389; x=1797330189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
        b=yhASem3UzCzLZgWey+5n8GTmVEM5PnsJqVcgE2GJDKfd7X6EyoRBNQQi670J1EyzUT
         GMwdWea96dA6K6wbdgbKGgTRktipRKGRtyvLXYoXguXEfjqVo+CoKDkYEREzGo6bJnNt
         oEXzU+fuvCS9LcqPWm0Qu3ouvWRYnpa1oFEFUr55zhFhrtmTqlkp17Hjo1KwhL+iygN1
         iskdVkPIhwYfRFx+3Ot6eGvxLZ3xyRxlcZNjI4r3qIhn6H/vuVivHVfI4aJhs2R5dtuS
         yS/eWWm5RC5ap1Pxku/mqhd51NClA2I90jeDnvJ7cxTnlhMd1GHDFoFw0gCAcLV/HgIg
         5W8A==
X-Forwarded-Encrypted: i=1; AL+hErF5eIeGyux+3b5dvOQkwA3LSBYzwlt5pWuFHfrlKV3oRM1EhXWUA/K9YUEM1/lwH0oo6Tn5Eax/XXwty3pjb6rf@lists.infradead.org
X-Gm-Message-State: AB4q+uHd78SmfpiFZ38YCjHSIGw/s08w6GkVnJ+sRXuOG2uaQBAIJoQ5
	Rgfy9o275AVMn0dGeWKinZ5gF9GByFFu9IDZwNwS95s+atVhAqjmhmFTOisVG6rCBH+PLfmwc7l
	yiyocNybzzqRT9PKnVD9zu0QhClgFzjYc8sATGpt7ETcAbZZpny5qrYe8I5cgvY6IataQmdjKD+
	vXUDa31Z3DrQ==
X-Gm-Gg: AZFdTZfKBeJpMF98ejQPZXlEAupnv5XJP7iAdSbQKM7lfBOJsWTl9hxsFQhqWcgWNLO
	lcRcF7lNHDTFBIEX44ULTfQDEPdoEmBSdN9lpw2gb2t6y+w6tbUoSEaSxFFLL3u9EX+RVU0rGdZ
	NcvqRhc1LJ0m6kKj+zD3vRCALrYM0e9c0N/we1cbxL4UT4aczB56g1Hk/+RRLB3+rxgLK1Zb2FL
	vweQlSocxRJ7iu4G7LhoqXhcqV1r/999Ug+gmlRnsIkZAXxMTvbnQlMSjgiEzSqfYY8vyPksvzz
	14fNw9tq9gfwVOn0/F3/Ct8vjBdcja0b5fLE5Qohpw/en4cIQxjQaJ/9pJPoXOXuBYeFJ4GCkng
	ZId6D8mYQPxXJEPbnaXxmc4S+1n2BFG2bNqUswU9d+kbfJyiK9g78zyYF880l4Q==
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr6732302137.37.1796725388964;
        Tue, 08 Dec 2026 02:23:08 -0800 (PST)
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr6732282137.37.1796725388367;
        Tue, 08 Dec 2026 02:23:08 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm30775076f8f.52.2026.12.08.02.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:07 -0800 (PST)
Date: Tue, 8 Dec 2026 12:23:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, coresight@lists.linaro.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
Message-ID: <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17da8e cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=A0wLUMQl_4Pqow-QvIMA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX0iNyaFZTKHFR
 3G4p7gQiuShLXWhIi/W8A5LmDB4jqvUlhXkfSJFdMyCUcRFiTKy7Z7WYfizKldgC/DrglhMHYVi
 Ku2wgvJLTYA36W5TP/qCS0j3IaaQDOc=
X-Proofpoint-GUID: 0YM0OiojTvEI3Bm8F2DkzojZrdSpWhSK
X-Proofpoint-ORIG-GUID: 0YM0OiojTvEI3Bm8F2DkzojZrdSpWhSK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXw11XN3+7JCnr
 aZ9YB7ocOSkkRp0YfqrhPgf+REbeBIkim2FkctaU0hXo3VmlI9jF1LxeIP3ESOaRnc4sZoECYHy
 gbyD+IjbUxWJBi4adill172M1FVwxsXlBTZxpBXorQc59fnfskaFJ1NzQDZlb54w8n2jK/j7gta
 K7axG0JKJ3FoxLilIfs0i72qww1nBVUaDGlZHtlSGinRx/rk/rHTkLS80z6wwW9yf5yduSRnMpv
 7baAkTZ35H2FUqymYBxcq60ZXSjwRkjK39w411nRzcHrgV16t4GA7XaktAQ5msoVJ5kbYwRMkWG
 AzWtG0sr7F3mSOCG7FFWW7S6Q9nkVURbyZtojV9UnqdmstPCxJNWBtyYnGMgStsR30tS8B2lv0L
 CPryOe87k2W+o/FyKE507PLOZIJPXbSKvjF/3axckqc/TPrPQY/BXitk48qZJB/I6NnSk7dFubU
 +tpAS5jeTeXO+mHihLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_022311_191162_CF17ED6E 
X-CRM114-Status: GOOD (  17.52  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-11-24 18:35:32, Jie Gan wrote:
> Add DT nodes for the CoreSight debug and trace subsystem on the
> Qualcomm Eliza SoC.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 2137 +++++++++++++++++++++++++++++++++++
>  1 file changed, 2137 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..f8774d1e615d 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -33,6 +33,36 @@ / {
>  	#address-cells = <2>;
>  	#size-cells = <2>;
>  

[...]

> +
> +		cti@1098b000 {
> +			compatible = "arm,coresight-cti", "arm,primecell";
> +			reg = <0x0 0x1098b000 0x0 0x1000>;
> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb_pclk";
> +			label = "cti_cdsp_qdsp";
> +		};
> +
> +		tn@109a0000 {
> +			compatible = "qcom,coresight-tnoc", "arm,primecell";
> +			reg = <0x0 0x109a0000 0x0 0x3080>;

I think sm8750 and kaanapali have 0x4200 size here. Is this correct here?

> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb_pclk";
> +
> +			arm,primecell-periphid = <0x000f0c00>;
> +

[...]

> +
> +	tpdm-modem-rscc {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_modem_rscc";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				tpdm_modem_rscc_out: endpoint {
> +					remote-endpoint = <&tpda_modem_crm_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-modem-1 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_modem_1";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				tpdm_modem_1_out: endpoint {
> +					remote-endpoint = <&tpda_modem_in1>;
> +				};
> +			};
> +		};
> +	};

Nit: this one goes above tpdm-modem-rscc.

The rest looks good, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

