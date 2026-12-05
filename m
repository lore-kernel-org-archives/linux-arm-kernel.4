Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA656606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1cbCcoLk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6zYfMtK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=; b=1cbCcoLkyHnYEn
	q1IDcECkB+0gUlYrGNkLMHS8+Pu2xOD8TwlGW7aeuy74zfmhWDFRsj4uc1UxqTbZFDhQab/r0PxaQ
	vMqcqhkTOTo3u3erkNajx9XFZnxm4udtEmNmUfGRLz+7thvGcpN6DOQhDsxo1y8zYYgpve+gmWR/T
	uPBeRxBYMcsmWguR1mpNMje+XULDG2tqARdQxgBA47RXXu2NiyuLNDYyWE61CZ4i1c67ttYKbEBDN
	FsnNVn5taCLz3c9CPYTYWsoZWfXW9Z6lwSt0XLBGuweeZx9mB1sPc8gREtwG1IJvs5eCxcLZhrClN
	PU6R/gWaXlsskYbv7n1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxrE-00000002vLd-1aq5;
	Sat, 05 Dec 2026 22:03:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxrB-00000002vLG-3nON
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:03:51 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K60Up3119060
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 22:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=; b=hvkh3Mm+r4RFcSOs
	7utJnZJggO+SV2kmooLJPJmS5EH1xlBWAw+tFilHNR2dUiQSbjaxgwN648u6Hsc2
	cpkBImTvJFWxgPdPVK5/gHwWR0JA5b3sbKsyLvwI7JT6Y7qJJivwOxLJVP2AFkzf
	hqJ4pinfgby+cA1Re0ZXVT2aNUlFAbHpp2k872e9wTzL6250XYFj/6pUSONZ1uoz
	DrouKqaodJH23uKdhe9ygy9tifPZ9xE80bUypS5okktehVZL0Nn/ZZ5CfSmvMjYH
	86u5bUUft30ctEzQxL7SOys79d6t8sKTI9dS5r04F3bdwKI13/qKq14B2Q+Piere
	30r6YQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4td6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 22:03:48 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212335e257so44288646d6.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508228; x=1797113028; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=Z6zYfMtK0S5Un34i6C750UxUCDtkEZHG2TzA/AbO5cBdiVUIDPgEATPRNqERYqeSr4
         dSclvqfJeKrsJFhEBO/J7aNgVUjKn3HldsY33tOMlRs59kwkZYsxuZkA5cukblIL2uJa
         MWoZbGIMsN+Gf7TdBM/M9zTot0g0hRuUk6SslBhW9MdLEP83CfHpRkPW2XRTGsp/WN5P
         BsuCflLR2Rs6+whpPaNnHRIQG6tWmFWVVU7oh8WaQubI0FLGHJKW47q5Hltx3i4v1akg
         M1c4E3HYBnZ7IgjT9lHRwA7ZeVa1hxLzviryC/+zISGXygj8o7a05pc54x+gwFjCxgBg
         10Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508228; x=1797113028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=eJpdhumXW+KPLCD1scINttyp9sSWDwLHAuDITgEzj2mv1Sgt5xWb4PxvjoxjWzoxiq
         FDIleciluMjXy+GQP3/zhFnHgHce3r/2/Yq4doEBBEJ3yQdv/6BAqRWOeFgb3wTBmFwc
         HDnJS6Ijqqh7ML7CmE+9F80V0Cc5Lxx7ANl0BHtHJCA5fcXM//HhDZKvCaPz13TV//lA
         ADV4YaZqtaAB33D0ZRpkU+jx4y5XPrKG+Sh5ji/QkJ3sLgyGiJdffzhOvqWlwuDR7pYK
         07OZ7hxJl+EY3Xudmfu+iGKHB6h83Om8lB6Y+fDem2aZ92OMasw16ELMfXXnsB7uW5OV
         Ya4A==
X-Forwarded-Encrypted: i=1; AL+hErEiGbGTQ+DOHNfKokNP6JfBotI01vvNP01IuhQtnon5vzZ+th67n/aJurb1+4oN0+JdN1+rQaop/9G5k2h6pyfS@lists.infradead.org
X-Gm-Message-State: APuU4Z+6YjcZ+bY6s2yDZLNGYAYVlkpmh7RUFZK8kYvF0nwRyqAbgaeo
	kOBkMyAe56YBFKAgf3ZHVB2R9baHR2xXk99ihog+lYzfQZJ5ZpzVHIQT0Ru0fP8zsITLKw7pQGV
	rH2in3b1rlL25NK2sfVO3gJEGOuL25AxjoOH5wA3RH8bIaXYUO8jieVxDCmo61HJVHnfeA8tdnh
	PZvA==
X-Gm-Gg: AZFdTZes8qqetKOXIRkuHoV2/+kIBf9MvkJOiT4fvexiKw2g3Co62SFE4wWqfj+SDgL
	ZZCiH9cXa+7BUb7v8F9cLiVFp/eNR4nSNDMnwW5PPzJgEOrHNu/8bMuiFCFqkCiMV31YXncLbVi
	a3v45TAs7KkSbYWq5B7gLt/5ucPW4EhBkW3wyN69NOnYPQl5bdWSbOyCxUh27MMcInhQXCeT9Ex
	9TR2njKugz7JOuhVOcReuCZ414NgUL3SOUxkEVeiIfobrxHmmd4nTw6URgqZYIYN5uZfM5dyCE+
	B34xVJqpUzLLWK/mJc5Lj1zfvvECxgz8Zl+l+MIOIypC32r7TdL1iyI0PnpTikn4NOpMj5n50gD
	gbbe2J8KVMmpD0Frb8fkK20k43i2qZCIydwb0pK31dnnVP6CZTno+XDBB2NBsjHJThA0Xf9KFlS
	8=
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952381985a.57.1796508227808;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952379085a.57.1796508227287;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm289977885e9.0.2026.12.05.14.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:03:46 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, Shawn Guo <shawnguo@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 0/3] clk: imx: imx8qxp-lpcg: Fix the clock-indices parsing
Date: Sun,  6 Dec 2026 00:03:27 +0200
Message-ID: <179650806957.1763228.5964750472600461124.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
References: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: TG5p16YntUykNcRXkJsgnnFIp0WVL-6i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX0zIwNCP3rc2r
 wwuQZ/RyQ2XzArsBzj23En+w6/X1MK3I1/lXGJvYa32DAoVzKuwS1JUE9jUCrn+gjmP1JHASbyK
 N3ZgAN7AxYCII5p40E2HISEmeAdG05M=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b148a44 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=tLMlQ72j2-ukZg8GgxgA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: TG5p16YntUykNcRXkJsgnnFIp0WVL-6i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX4akM6QpQZC2Y
 27a2ZcoTWX2YZ1/b+NShYZ6+vcOLFogKhnewR514T/Lp1auIKjXzhmN/4PKFLwDgxDPxzUGnX23
 msDi8VsRTU1kcfpKEliaMF6yBLREbJEYvwOX2VVQe5pyr+dEe/sCWIvd5I+U29JOoPcS3hZ1bCj
 84f4K/AMAE3dxEBizQBQ/lQkPCQo86UyWntr30cMFJMeU4k8gZ/F4m4FnnAM3UjoR2qN6MbV51O
 vXtvRyt/y38R+HCkYYf2xZSXYT56rtZFTB5SLfUQZSvRtycU/PEXcGBUIlp3upkSZP3XZZbybF2
 pXBDEA08/0qNZV3tRWIW7vzT5asDV9gNVo8GXaD/VXKgTXCg/RLNJasRG5aJFvenZ5GGt4LiAQd
 PwUsZ9e0uXMyPhLkhPxT4Q4Jbxh8eQdlMZ/JDDYMX2St4SHwWvxDshK1vrAa06f5dFUFlQ+Z1WS
 jKj9K4RM58BB4JXDdTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_140349_955957_A91CE955 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 02 Nov 2026 13:48:48 +0200, Abel Vesa wrote:
> imx_lpcg_parse_clks_from_dt() trusts the clock-indices property of the
> LPCG node. Duplicate entries leak a clock and make the error path
> unregister another one twice, and more entries than an LPCG has clock
> outputs overflow the on-stack arrays the property and the related
> clock names are read into. The first two patches reject both. The last
> one makes a failure to read the parent names return an error code
> instead of the number of clocks.
> 
> [...]

Applied, thanks!

[1/3] clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      commit: 1c13bef128b6644ab53e08e8b1d8fc5ae38d171d
[2/3] clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      commit: 0e8978abd53e82556af0ce52a9ab4df961afb0c8
[3/3] clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read
      commit: 6eba3fd48a2e8e488063e43fcabe1ea84fe5a562

Best regards,
-- 

Abel


