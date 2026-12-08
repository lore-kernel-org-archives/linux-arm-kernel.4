Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5497C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4NAlVia;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeDLodfq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2/am6Lq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r3JubxeowtTmrUpmmRh5EMKB8NutrLQPzocyYhIx0m8=; b=u4NAlViaJgabkfuC4XZ6UUEQaL
	f3Xc7k9OqayVbfsrLMq77Gj+RWEDIoSPhFz7hTt9MiNIELyyEo2c3KC8dv47kXaeiRQadf7dsrl8F
	0pHoypMB7bv4StuTvjIooyiSG+E9/Z3lDdXYXD2o8tJd1PyqMiDLUHj7My/wdc8UjX5+M6pH9RjHT
	bWRqQfbkmaeJA0hJ0/ZvERXpqX+TWgRV1x93NSrmgCvYIFn7Obn02MgjK1DfbVS7wFKGI4vQJJvTN
	vJg6paUy7TRnbMa9ms9RWtgIJ7glpp7ke77HCOrklC1zJdgxcqxYBYyr26CRvTLTkJbiNHxiZmiYt
	OpCgrUtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas7c-00000008ivp-1vnp;
	Tue, 08 Dec 2026 10:08:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas7Z-00000008iuM-26Fh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:08:31 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R4eD2100533
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 10:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=r3JubxeowtTmrUpmmRh5EMKB
	8NutrLQPzocyYhIx0m8=; b=OeDLodfq9Na1DDZhlDurM0fIVISHZJZJgxgknm1B
	BhJItAJWmqCLjmJP26AWX0T71ptB0DgbT23GxiHz2khNuXp58bF5fdn5By5yPsXv
	jmXIJErAxZqd/DqwH5/gVqhGsArSEKnauc2TrX8Sk7b6aLeWBR9ITOSQqzz1rfd1
	I24okgQ2kB6HYO4qf5ie7GJi51bb0Z4kD4Me38oU1Xh1UgV7aAzNc8LiksyxPIqI
	cgpsLpZ4XvpRHertuY5bvrHjiNA+FsuPQH/kcWbsUo7VJeF1eID8aDU++LT+cl2X
	f+yus8XcicNiD77MMFVt/aL6O3NOVg7/R4Vno35KQq3m7Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gcbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:08:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3ba8so687147985a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724508; x=1797329308; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r3JubxeowtTmrUpmmRh5EMKB8NutrLQPzocyYhIx0m8=;
        b=G2/am6LqtYjyA7tq/3JauKCQ5BWdSbUeHXnIY59su+dvOtB9tfv8OOB7x5ZwI3Wcgh
         XUfYg5S4en0FwBaoNBk0sPq/VjkPVPqMT9mlZej7WWN+BP0BcFX2EyIegiQe/FQRDPOh
         CuT1WGf3KvUNrQSoJCQnkUNqmIE6BfoSrnL1/oXGMenUfcKA5NYgIU0mrpMUy5Ev2kIN
         mHCxk0+481SIvqoDAPbtc6ZvXqcfwhc/bZig4MDf6FzGQ44XSlBZDmbIVkzAr+cvILaF
         zdu+acAkat9PINQzrBodajQFH0idG9Gz4J/eKVBTKMPzqW+H9NXHPIavDUJhnaQPOARc
         iqIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724508; x=1797329308;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3JubxeowtTmrUpmmRh5EMKB8NutrLQPzocyYhIx0m8=;
        b=MPrEikIfTIPvo42o0V4PFBrONTSU4VpmsH3Ts35hQM1smundj6ipFMrOpP7v6aRmMs
         QTZ1XB52WFrkxSRdAjDewtfu/0fmuTFxTQPDxO99CelikaapylRH1iC0YJH7nZEz9WKZ
         JwhbHJFzonDZPdJM8v18YksSmyCoPjMKOIcAlbu0uch3CryJVnF5riDl+JSFWPyOOccU
         TPYSnqVpQklsusjRd06WPNy05uRXyICjBtyoCCR4rB26ZC7pgnjB2HFUotNMKN8kFxLw
         J4JKBKMIEFJImPS7cSvLk7xBw57FKVOZHxzOmTm8kkZjc9MCn1mxwTu+zgnDoxOlEqJA
         cYhg==
X-Forwarded-Encrypted: i=1; AL+hErG0NoNieSkQubQFaSBoG4dg8W5YsdQpcICnOGpsk8/SqyaUtSBcbNDO9cQ9M+sWK4WD5ZNI9RJgFiz/8+/361ZQ@lists.infradead.org
X-Gm-Message-State: APuU4Z++gEd841IOTVhd9rucN2STV8Ze1vPbEo66J0dOhgfzqPTIdG8m
	me+JDyJbd8pYjABR9jLVVa5EjN010qrr2iZm6Zku8QYy0qRJ2o01sfXD2jHAvYXolzODeY3IQTu
	hScdokoDgPMsC5XBnfP8SK0iCcuRJMscZSJXHqk3lOrcVDj51Mh7jtq0CHg2ukTpIZq3fW/A64S
	QOtw==
X-Gm-Gg: AZFdTZd7gFipvSPUw2FWThCNQ+9wD84vtaS5w35TeVUfoyTpqj2FKy222gc5dHx6u8k
	rOEViJDs6G0baO5GjIGw/uS2FYjnjhSMEWQzFNtRABMI8KOztpHWvVDfCaAQkVW2QwpO7FEzmGe
	eW6tHrbA0h4D7Qvo8IqMcG1zEvS5HCDSuylTCu0iC/1lhyukBY7pBJ7Z8dvRRd9L38b6Ek3J4a5
	BUYrxie0rGYTQiSuTgodSLupoa3Dr2x+v0acW+AJdXI3KtuN0bV9OOCfavklU+v+Dby2aPs767E
	Rsop3RcStpT2Sg2ARdm/LYbl7jJA6S4cJ6IZ1fHo5kTJAJT2phP7gR3xnD2K/39RFVkrjr1FpwJ
	qZs5KT81zkBdTU64DbRZkgNFcF39oyezAn1JDj/2Ddxs+f+1yEqrnCRfuiJo5
X-Received: by 2002:a05:620a:29cb:b0:949:6ece:8aff with SMTP id af79cd13be357-94a82cd2ec7mr1994861785a.55.1796724507427;
        Tue, 08 Dec 2026 02:08:27 -0800 (PST)
X-Received: by 2002:a05:620a:29cb:b0:949:6ece:8aff with SMTP id af79cd13be357-94a82cd2ec7mr1994858685a.55.1796724506799;
        Tue, 08 Dec 2026 02:08:26 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm37057415e9.0.2026.12.08.02.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:26 -0800 (PST)
Date: Tue, 8 Dec 2026 12:08:24 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        =?utf-8?B?TsOtY29sYXMgRi4gUi4gQS4=?= Prado <nfraprado@collabora.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: Fix SID bank calculation in RCS
 interrupt handler
Message-ID: <o3ta237lvm5vcvid655qjmgbwod3w5yqyd53xrb4qhtjv4beei@hnk6hmd6z7px>
References: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX+K3v3E2+epCf
 Vy/dmxwCphI+00BxHjsQsxVgFCkmuJps6y/jb+YFf6x6mN3fAAvyvTQjzBmpgBglp6fkR8aNkoC
 579DN1aTFK0PLJqydrcVCEllgy82wps=
X-Proofpoint-ORIG-GUID: Dg8OJCRBq4ZEkSvXdnvvNlbypvsZDFEw
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17d71c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=N0kxO0_B7cy9Ro93dEsA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Dg8OJCRBq4ZEkSvXdnvvNlbypvsZDFEw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX1PvBV8JngobR
 6NzJdxyEQb4lZiIIx+AmNwzbByNLGEElbyuhgw//SukyK3DKlEi42J9kgday4IS3YMr2yh9zNrl
 ts1POXq+z+/DXpNIUcYOTYkr6rJpwCu9gcmwgs5aPRPKIFqTLlIoS12SZ+jSGs6QGLdENBB1B7q
 iAJNOd/DRZLAG9fEw3SD7OjJv0hSgqfkUNI9q9t/kZSoqfxwRmY9WtrhOCSk0Qw2sGITZOJwXF1
 EYnag4f95g/m1+FTKqmmMZqfmeRATLGtt+v0DkRNcfaihxv1D206jG2doDSiete1A4yGTazI9kZ
 gsAicZ66BZU/iS/Petw3viNvG0tpSFUgj1K+acgUVQn57uzSsrKaTvmv1N4G4rZ+WQvDWQAyvw9
 G+isNyhdsdSjBAYpPeyrWFNMLT6wzStAPkDtRsUekc8LS8eHYXEzYKsjOGmEMhh3UlKT/fkb1Pu
 iGssVaoAR9FqVNolrxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_020829_551110_A7D962B7 
X-CRM114-Status: GOOD (  13.69  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-08 01:16:18, Haipeng Lin wrote:
> Each SPMI_SLV_x_y_EINT register holds four 8-bit slave status fields.
> The clearing mask and mtk_spmi_rcs_irq_eoi() use an 8-bit stride but
> mtk_spmi_handle_chained_irq() divides the first set bit's position by 7
> instead of 8.
> 
> Divide by 8 so the calculated SID matches the status field and each
> iteration clears the selected bit.
> 
> Fixes: ab1b3469fc28 ("spmi: mtk-pmif: Implement Request Capable Slave (RCS) interrupt")
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>

Looks simple enough to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

