Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7536F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3MT6IYsz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQOzA3A/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ft65bV3+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=; b=3MT6IYszGMvozb
	gJ4H07XW+8B2BJ9ahvhKkWTMwWmHXQpk0nm0oomIhi7hOyTxrOTz6JhLVS2bsRfff0TTixobY2k6k
	ju8W7Uk7G4vwfNLMJ0nMKU5H6xrC/bxBIFMNwcHjvaRfMRCxWmBwGWyq35bsd6qmKuzGBMp36+X8g
	EPd82V7QiwZA8tAc+KuhsqUTlTcZug4Vhg1FeakeDvlGGb5rjMV2tVn6NWv6ZQCdAwUZdDo+SYtX4
	3qSo8R2ltI2PbVAynx/dFKCzpYCdkMLxH84s14p1T/w+MHhO+rQlM+AKQBwNrquTTfIeuJmFcSxGp
	0j5xoEDLWWS+nEJOhH8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiSX-0000000GDiU-13Ug;
	Thu, 10 Dec 2026 18:01:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRs-0000000GDKB-3HqE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:58 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACmIER3177823
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=; b=oQOzA3A/xaiv8JxK
	u6tIuF9OpGYtrU2ZEeYvtmrPO1OQ3qQ+XW6vtIbagEy6KipFrDN+6gSmKkJq5C0C
	srlv50YOtbjkUAFLcjd/OmAAcMDkhx2C60I2Zf4b0KblorpSsGMZzJx+8jPwMlAL
	fBiXAZRowK1kqOJde8m0nOqjygFC+3A5P18Q2lUF8WrtePeiXdme3ZgKrxMH4rDl
	+VnzoXTRU+UaXbRb5mWBWcK3mLNMiZfn4psdVkr8RAf/cc36uzAIa0O/ihCs4Qc+
	WXIYSPOcq9OdRTwbVpzDhTT6AHjkJrUvG65OgaB9Ai4h+tqnw6B0Cr1J/yr8MNsn
	ZzOeMw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8ju49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:55 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso76567a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925655; cv=none;
        d=google.com; s=arc-20260327;
        b=HtooDSsAgYJs/udDSPFYXkM6hrI/3Vn75i/o6dcEphFVdwNIaV+btEeaCSicT8gLIG
         ZPdFDcAckERDx2FSfiS4EvwLBt7JzYNfto0SEv7eC4Yhp9mROvcniWKhtR6Y3ZpcOVlT
         OCjGpgOgsHuY0Mszv7/JtFnZau7gw4eAwaysURQdGPqiwoLBhkxIfGOGEZ9uZL7wwHRo
         BoLjZj3zlEcZhIffwphnykzBEv0o+USL6NldFeir1dnhllVjWM92Ps2ugFD8WLGdYTHR
         wpa7OzkOavHdgfF2F3/sLJnFwiNfIqXekcjrV+1HHyE+7eRuitb+tHcrsvMMK6W+6IlY
         oVFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        fh=ZN7uVfiE/b6V83EDuWZ4Uy9vk0FgBQZlncw0gWj9OfU=;
        b=l6n+3J8BEmU8133MvgAx2+1TH8AQVBGsHbbMqvrZwaFlC9njYzVTGYgOQU5B3qOrkn
         GiJbSTmH71jyl+B0dYKQpm/W0XkvD76ZLR4URkCgphoxc5XpoyKrffRVEdPznsrcjlbJ
         xDkf0DXWtjJcaf9BkafS5KeH0UEts5chpjmkIZleakXt6pToqGThlKEuGpmqyGTvcMo8
         ySzX2uKj5jIi5a+6DG5c9uJcY3pY3Uucfv/Qst5ElnypcQi1YbLx5tO2fbBK/zp5+BNO
         RVmwoAIgCK4rwsDHzYz/8XMA201Lk7AKWPfLFv1iKedRxFWU7gBohXVn2UxNFh+ty4uq
         bG4Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925655; x=1797530455; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        b=Ft65bV3+32S5KCzwMZirGQS/ea4vyHnxpUTCwGCEqbGIiB9fk0rNrafQ7QuW/8VOlT
         FSKQoTwwq/pc4v5H/m3TK+fRmTsH82x3bh/9k3rD0zbbWxTJocswpP3c7RCwzUIzw+g1
         otDikwmkKVXKT1JwMwde7jSm86mvFO+Nd4hZgOOUsYr2U0AmSb3kSp3HiQicT/Wz7Aw4
         DwHhmRe9MQo5DtQn+X5DwjGakdSp9Zxh9U22n25wASYIYNRAcdttGwuCt2TFdlUopGox
         yY/jYx0eCPmAUGE3orxOFUjnunjdtSNfR3Wki8Ct4fpNMomQhNqsG3VkEW+P9ZQEh9EN
         KXTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925655; x=1797530455;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        b=ZYTucnrVxbj2orU8bDyfTIB74aByYN8vbZvZsC7F6VSbA4u7QrxMp1HFsTrohqcNrl
         V6EfCf1U2AZBEcPNKYU+LIkBU2VFOGGC8upODtev2D/K8gRDSXzsSOSyRDXuobkXGo31
         5mT3NHMkLmp8vj6fiFO4mrNIfxtrprGCQUzdSvSxXvtttXuw9z3AGTGWjLhMMF/s3pjG
         uvzB/08Ai7cFp4mXN/BLLxRRa7LTKOjPcyuTFkpYiGp0l6BGfen38kwqqV5oNlI/0U2n
         4+5YOBMLh0KMXzBL3W63VQ2T+NSSAzZrCG9hya4MgVOINOcBk8mHATE4QC/JR+QVBw1u
         oRcg==
X-Forwarded-Encrypted: i=1; AL+hErEMra68clz2ZAd4iC6jLHNHkp/qqVpMpXlrwd3T2UOlodm2/UMSf4xTLqaLDhaxLOf/WnuDEVWVrAwLpsaqIfci@lists.infradead.org
X-Gm-Message-State: AB4q+uEd+ioyAOwwb3/2o6mIbVIaOgLdujWUUpOam8u5WztBQMEiHufa
	58CTTKrNiWRmbGaYpukg6IqheHloK6LRSdki0imVjucsezGI++bpAM5aA7QirOH6K/lc00NOLwm
	2alTtmoKCClnfBWIK5JJIVBWDtycjgVZ1KIWEuFs7qpPeYjlnhNYt0KLFmg5GgceZk14ih5LbAA
	SXQfBnGiDkQf5UPtMz/EnGQMj98VN8KJltaqAsh7An+NboMbMz6ib+WnPI8NjD
X-Gm-Gg: AZFdTZd8vdUs2UyBdWWTggBW/++Xx5uUYl68WnYltWKvU66J/FWZkuD5uLw8GqBctQN
	FucTB8lhkYK8kgeqbLIxFHTLhcHv7BS6sxCzZBrEs7nxr91kTQHjAMEL+WMfJqlbIn8rxAspkjQ
	g1hsHeZ05Xxj+7DiYPfpp86hfT8vSWGaHOul003+xtqrpDn8fNXtv3cADAkw==
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr6849728a91.62.1796925655104;
        Thu, 10 Dec 2026 10:00:55 -0800 (PST)
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id
 98e67ed59e1d1-3b86f857ca4mr6849675a91.62.1796925654150; Thu, 10 Dec 2026
 10:00:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126164058.2373605-4-ivitro@gmail.com>
In-Reply-To: <20261126164058.2373605-4-ivitro@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:40 +0100
X-Gm-Features: Aa3M54qLf067bpV05BHirxb1aHq5JRwOSHL0H5uvmiRanN31hfVGP7M2jvOVJTw
Message-ID: <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the
 blk-ctrl virtual devices
To: Vitor Soares <ivitro@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Vitor Soares <vitor.soares@toradex.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, Lucas Stach <l.stach@pengutronix.de>,
        Advait Dhamorikar <advaitd@mechasystems.com>,
        Marek Vasut <marex@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
        Adam Ford <aford173@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ae8d7 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8
 a=5E67qLcY9s8rdVdcnZwA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=kCrBFHLFDAq2jDEeoMj9:22
X-Proofpoint-GUID: 3xZzLrup2nWG_6q9eNX0kn-TFpxBu5k4
X-Proofpoint-ORIG-GUID: 3xZzLrup2nWG_6q9eNX0kn-TFpxBu5k4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX64VyqSaiyFzO
 Qi1F+9SRbPyL6XZCMdQgP0SB/55MzrwBE5F28S44oGs+mHn8i8xTHpsC1wkQRo0p0jpmsfTED2l
 wx+iYsBTQhUSfMQrYKsaVtksVD9f6zNfXWU+gwLn3TOaf+m68OMS56fGBZZ2VZkyfuQg8wi/0Jf
 udbMjs42AyDdT9KQGOEDFUcsePba03MdiTbmk3WkXXbOf1AEsjeaH+cOV0cL3CUAeQtFJZmqKzE
 fnuzgqJ9V16yEcH8Ka1zHrW+SaT2ikNErG64cjgHoyWi9VZoFuphEUm6/QD4u31xTb2AsJra/yF
 dsREiC0ROPzrp4ZMOK29Jr+IwlFpcY+RYeTvEW+5TB7plbi38SUfFHBRiBJiNMwvQtq79sz3m+l
 nc8R6MjEw+nfn5FrvD83hCKoSSvV1i1oX34XfHrcYMWo+SfdFL7zIRZc/26nzgErnPXQMrjEiYd
 yOp0ZC38vof1ItrpnVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6PucU/vI9Kzx
 a8T6hJZnHr7YisgxBDUfEJ3b3ZIQQAzE1QR0AfmL0jNBi/asBXnxbQaGVoL1D+khrqdPQNw6svm
 S+cDtJkdFns1mmUSMzQnmv6CB1pAtuI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100056_830513_F987AB61 
X-CRM114-Status: GOOD (  32.81  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 5:41=E2=80=AFPM Vitor Soares <ivitro@gmail.com> wro=
te:
>
> From: Vitor Soares <vitor.soares@toradex.com>
>
> The i.MX8M blk-ctrl drivers drive the GPC domains through the virtual
> devices from dev_pm_domain_attach_by_name(). These devices have no
> parent and no device link, so their position in dpm_list relative to the
> blk-ctrl consumers depends on probe order. When a consumer ends up
> before them, the system hangs in the noirq phase.
>
> Patch 1 fixes imx8m-blk-ctrl. It is v1 [2], now also linking the bus
> domain virtual device:
>
> - i.MX8MM, VPU: the codecs resume before the virtual devices and the CPU
>   hangs in genpd_resume_noirq() of 38310000.video-codec. On Verdin
>   iMX8MM this happens on the first suspend to mem.
>
> - i.MX8MP, media: reported by Advait [1], the CPU hangs in
>   genpd_resume_noirq() of 32e40000.csi. His debug prints in
>   imx8m_blk_ctrl_power_on() show the stall at the first BLK_SFT_RSTN
>   read, after pm_runtime_get_sync() on the bus device returned 1.
>
> - i.MX8MP, VPU: a normal boot works only because the Hantro codecs defer
>   their probe until the blk-ctrl is bound (the blk-ctrl waits for the
>   imx8mp interconnect module), and the deferred retry moves them to the
>   end of dpm_list. Loading hantro-vpu after the blk-ctrl has probed
>   reproduces the hang on resume.
>
> Patch 2 does the same for imx8mp-blk-ctrl (HSIO and HDMI) and is new in
> v2:
>
> - i.MX8MP, HSIO: loading phy-fsl-imx8m-pcie after the blk-ctrl has
>   probed puts the PCIe PHY before the virtual devices. On suspend the
>   HSIO bus domain is powered off first, and genpd_suspend_noirq() of
>   32f00000.pcie-phy never returns. With the module loaded at boot, the
>   PHY defers, ends up after the virtual devices, and suspend works.
>
> On Ulf's question in v1 [3]: the GPC domains cannot be genpd parents of
> the blk-ctrl domains, because their power-up is interleaved with the
> blk-ctrl reset and clocks (see 25e252bcf159), so the blk-ctrl drives

Right, but rather than using runtime PM to control the parents, can't
we use the genpd power on/off notifiers to control the sequence of the
reset/clocks? I did have a look at the code a while back and to me it
looked doable, but I may be wrong.

More importantly, the problem with using runtime PM for these kinds of
cases,  is that I think it just works because of luck. For example,
what happens if user space writes a value to the runtime PM's sysfs
control node for the device? I believe that could break the required
sequence, right?

> them with runtime PM on the virtual devices. The consumer drivers only
> see the blk-ctrl domains. Runtime PM is disabled in the noirq phase, so
> ->suspend() keeps the virtual devices runtime active, and the runtime PM
> calls of the blk-ctrl do not fail in the noirq phase, while the genpd
> core powers the GPC domains off and on through the virtual devices. That
> requires the virtual devices to be suspended after and resumed before
> the consumers, which is what this series adds.
>
> Lucas pointed to v1 as the correct fix in the original report [4].
>
> Tested on top of ulfh/linux-pm fixes:
> - Verdin iMX8MM: 20/20 suspend-to-mem cycles. Without the series, the
>   first suspend hangs and the watchdog resets the board.
> - Verdin iMX8MP, hantro-vpu and phy-fsl-imx8m-pcie loaded after boot:
>   20/20 cycles. Without the series, the board hangs.
>
> [1] https://lore.kernel.org/all/CAAPs2HTo=3D4+AEw1+vcU6c9vt_O2BfF+gv3FFvx=
9G3KLLzCOsHw@mail.gmail.com/
> [2] https://lore.kernel.org/all/20240418155151.355133-1-ivitro@gmail.com/
> [3] https://lore.kernel.org/all/CAPDyKFr9Vzgm2C6Z57Bg5mUQxg5LK6goN2og3+RC=
3BkTZjiqJw@mail.gmail.com/
> [4] https://lore.kernel.org/all/8636fb8d9809aaafbd8274ec0dbfc250e1113c73.=
camel@pengutronix.de/
>
> Vitor Soares (2):
>   pmdomain: imx8m-blk-ctrl: fix suspend/resume order
>   pmdomain: imx8mp-blk-ctrl: fix suspend/resume order
>
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c  | 29 ++++++++++++++++++++++++--
>  drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 29 ++++++++++++++++++++++++--
>  2 files changed, 54 insertions(+), 4 deletions(-)
>
>
> base-commit: 458777762756acfc7d2c20067cca6cc817cc8dec
> --
> 2.53.0
>

The above said, I still think the series makes sense, at least as an
intermediate step.

Due to conflicts with queued changes for
drivers/pmdomain/imx/imx8m-blk-ctrl.c, I only applied patch2 for
fixes.

Please rebase patch1 on my next branch and send a new version. Sorry,
but it's too late to manage patch as fix, so it will need manual
backports to stable kernels it seems.

Kind regards
Uffe

