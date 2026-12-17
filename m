Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CDF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 04:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cd1OvzTg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o2LNbTVO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhL7QiQO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=; b=cd1OvzTgGg2muO
	P3uRNNwche/+EorWmZ6OgTXNRl+Bh3C/CfTuluE4DNxbkm9T1OMWAbwcczuQMZ0fhUoGyOLqIoLta
	+RXXUlK8wwmor1cQTAIecFwg8+KwnUpvIsSQREt5DsX5zjGyINnjBbW9HheW1DbjUeZH59YWasohC
	K/+LzKOg1A2hFXuc2lOW9YOCT8MaKeWIItyDL2M5l8pI8zSaU+714AvMzKgw+UFuq8sVqV4CqQGnG
	BxD0gYT/BginrZrWZrWNUeD5rGP14fgqONkEMwbiPtXe0KjdfwLVkLTyLYOAvRSfttN4fl9mvlGKV
	jwwn06vN/UobYRDiCDqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Je-0000000FggA-2yKy;
	Thu, 17 Dec 2026 04:42:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Jb-0000000Fgf0-1VSb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 04:42:04 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3axSa1317819
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:42:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=; b=o2LNbTVOHrRXZcgw
	lD2YCfpMS02u5uKcx5yeufCh03d0sCK03rR3buvxNCq7xKkmfZZCPCVM52Ukuqf8
	hn2cznsQpjC+Onx13Okl4jgvS/53s7yRtvZ0I9m9oQ7uHnAZPFxkvr/NturGEUiM
	7E2KmF/UNfxbnTwa9ULbMmeaz71MH+SoXAhZjsgq96BIFHhYp8JogNykkV+uoAhu
	4c5Mab94CSxzh4BjzD4iPxIK6RXY7p311BlqB6rDLYXwC8va0NMhNW0Z42rom7lI
	RGo1y3XVu2z9WQZ8BBEBsWpFE3e5fP3sYFbvnFoXt8VaaM/6fgvBD7wGecBwllHF
	KgPCNg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgv44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:42:02 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b975577bbbso32246a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 20:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797482522; x=1798087322; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=KhL7QiQO6EN1wM+RzcBX/TBwwUEoQvjePfUGfaQPP7ghhWsD7KMxDKBwXxmG8cAXX8
         sLXfpLwAoX5r8go/20rB+J6/2jzirukfGkz1PPYZEHVy6/0Uwttfdc/2wOnwOqdKMW/d
         D1WjxFhOY+XmRP5/+J8qBLkBqWHFcro7chpwNLtjxL9XPyI8auHVczz6Olf1YWeJoXux
         n9CgOKElMkGTojvCeCaja/CqCJCoB2aJ6IQ1AYYjO6DUg9ejDKyAXZsvORhLaq9XhjQk
         jEJ+UEP0EQ387eKp4ANsSM3zRd+B8jmEBOQbOkJd5jGkOekX1ASHiS4DpTcKYlgpOPJC
         hn7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482522; x=1798087322;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=yWUrRroqIVA2PYzshBHY/4pGi0sKmNUY85JY1GVrlaNfGIcDfO4zYEY2mv8PK0Trqa
         bAlhIFjaOmsKjntwvf42BZiIdTMfx3Jo3TghfveSsmORBruw/2UwE2OgosxAMWdycfqA
         zfgATXdbs0t33rvdMfx2392rZQrlfR95JYJTHhpkKHVY8S8oWsgsu43N4A1eQ/xTZXUJ
         Z/NgyBheSkR6GHmnsSnhla6QO7kSHPtJxNYPS3yivBM4YnmWjRVQou19UCErugz5gMVO
         uE2/CK2uJ/TqZLEJziPAygT7dW+3F6KCLbeRTtYdgUNxbHH9RAdIrfJRUM4DEt2D09WF
         O6Pg==
X-Forwarded-Encrypted: i=1; AL+hErG9t5uu8j24DJU3DbZgwOZKot4ZL2/Zlysg4Lb6mcXb/dYMG3LxtAmiOblTf0YSkXSrUrzG9kY1RR+nr3t5wIZV@lists.infradead.org
X-Gm-Message-State: AB4q+uFTe5qYNlDvtZNSWtHd3gSd1VNVSfN0IZ39mlhpwfYyWSelRJvy
	Y+A1lVjAASywTPOT9HHFUqueAuAX3KWY2NxIS9XATNpJVMNDFhzUsOQsiSJnSdACEUNn7mFPT27
	uKr16ia88DjvZlB0sbcP8uiIE8drrYt7+ZoGnljOgzFSO4noLNL/df0rpgR6kP+GNmLzvTMGSgw
	TV/hPpaYgNXA==
X-Gm-Gg: AZFdTZeJaT4Xujs2j0iKjY6rJnXUI6NKP0z3bYNUvRzFParwY5Mvvc2B8bnEpbu6L9W
	2zaBYjS9JCF58JLl1am+HMAPEcVQlRqA3/sdf4iwPnNvUun4fNhpkEadHzgCVPF1r5aN0EDpYlY
	nJFv8qaiQSOi3LvqaLnqAXsrShdNC7trVLV2ZGooUBcXkONw1wTMv+FUYew0kX8K9x0Dr1/Zmn6
	4sbv1YbbadsdD8EMmlByb8a4MRMfdWgOCgUgdO17y5C1R0PHN6pjXYvDrXah6cIISxqRd1LihG2
	EF7PhftuUag//N6zt8OABE+icpBZ5z5EWzrbgxyvy6mPoKXqSJOk2GsKLLWFa0EVhK2O0pkwjid
	3pJv9YOclIU6YU6oWMxqKWkNosq7q70+b1H4lh2/ecs6ZG+wuYgyU3DL1PgUgGR4ral7VYehT5l
	N8aFjHH6w3VJh3NGA4
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497287a91.14.1797482521829;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497266a91.14.1797482521424;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm13890008a91.10.2026.12.16.20.41.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Message-ID: <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:11:55 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>,
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
 <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
 <20261216-205045-re-4fed118c@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216-205045-re-4fed118c@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfXwmbQyCEFHjc3
 cKgGO2JVxNgmat/NHjXxapsbInfTqQHs86M05GgO3i0lrjSO0aRJh9z1zTNvVZhSqhsZRYINmPq
 RgMtCSwFabJUoWhE4c3h0hlrV+lvNjU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfXwSU8CGx/hpo5
 HQShDVW/SqfNr5wT9+ZLgWadw1C2B7eTiUSFFvdptDYKpP6YEAaMHSEYOBba1hpF0pnTET/EAO+
 GnTkOs5IBB9RvWHBgBqo1JcIEtjq28bpxOMU3hxNAFpWs0YiACtJPx2bbJQSt3RES1arpAIAmMr
 kkMD0b7OmZ44kuk8M8JuwtofeVTHNx2rB/uDBautosAgLR5ITj53ZgjXguKqeihX1ZNHyWr+BIZ
 eo/JJzap7S2wUwOz2qwUT1akkvI2NsvVSpXf5nF/vVvt4aab4EZ505T3D5TZtisFAPVAn5iCplB
 WHyPuAyyw8TRjYUv42PRTAUt3M63kALSHDuc3BMTohOBoRaLsLq5zciop93l7M4O2l6gNswZbq0
 e+edYkUZiZqNGax9SCvR8sVz40NuofpEw72Ss5tZw34604l+xvMH49C5rcYmtDpnK2mUd0dojC1
 xa1mFPFN/PPmuNbhy+g==
X-Proofpoint-ORIG-GUID: 2cBR9azx6WJXg2WYJlHt9_6PzfT4Fhx9
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23681a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YULWjUI1_4xt_-b-a0UA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 2cBR9azx6WJXg2WYJlHt9_6PzfT4Fhx9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_204203_406424_E69159CB 
X-CRM114-Status: GOOD (  19.10  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 12:33 AM, Igor Velkov wrote:
> On Wed, Dec 16, 2026 at 14:28 +0530, Krishna Chaitanya Chundru wrote:
>> On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
>>> On SM1 the controller sits in the PCIE power domain, which genpd
>>> switches off in the noirq suspend phase.  The driver has no PM
>>> callbacks, so the controller comes back unprogrammed and the first
>>> config access to the Root Port after resume hangs the CPU.
>> If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
>> domain.
> The flag is per domain. genpd requires an always-on domain to be on at
> init, so meson-ee-pwrc would have to power the PCIE domain at probe on
> every SM1 board, also where PCIe is disabled, and genpd would never
> switch it off. Setting the flag only when the bootloader left the
> domain on, as the driver does for VPU, makes the fix depend on the
> bootloader.
I would suggest to see this series [1] and incorporate genpd patches, which
allows the controller driver to decide to turn off or turn on the GDSC to your
series.

[1] [PATCH v2 0/9] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay enabled
across suspend - Jagadeesh Kona
<https://lore.kernel.org/all/20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com/>

- Krishna Chaitanya.
> Hibernation would then rely on the boot kernel: the board is powered
> off or reset after the image is written, and on restore the controller
> is as the boot kernel left it. On SM1 these callbacks handle both.
>
> Igor


