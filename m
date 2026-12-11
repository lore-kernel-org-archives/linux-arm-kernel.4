Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F93560A6F46
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WmraYFt1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyAiVpte;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjQ5xGZw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=; b=WmraYFt1C4NMjt
	seIyGAGJEcdeg0HoUTA1thrMNvPg6wmyjVYEm0QJ7dw8hjr6/2a/IFZoIPrx/HuBit9YOODDj4Obp
	jf8VXfJCVZ60hTHO7s+g9qL2Mm6FkecRIOBeXcoa9cRVnuMCCVY9T7wYSDqGaVXjPqe2Y+tXyrS4f
	T8O2yUznkh4Kp70lY9NC6/oO3XUZkKUMVAQxS2ca3kR0EXLwCHUFUGkeJMLTNsj4Dr9Xp0IsNarSs
	6p6P7JVjxRjKj9JR4ULGiusTV1pfLQhenvlIfkhXB0icYuC1nSWOKgc52Cahk8YA7LJowu0L+waZ2
	pTdxmQkVljiKezYZE7dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuT5-0000000HTOY-28kD;
	Fri, 11 Dec 2026 06:50:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuT2-0000000HTNe-2qEu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:50:57 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JI1C3980642
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:50:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=; b=WyAiVpte4byzdV/Z
	XvyJ6xZxKnD7aYbvTCBxYvs4SG5fyd1e7WMQ8Q+PRIV20Bc0ngD7JA9VKNz/sc/L
	7URcWYE2zkyeQ3R0lumEXprxV5eEy1h1GLq3PYvKZnTuPZhiic/yJhO8RQUIRYQ5
	wEvalkqxmpPosdhLQ8Peey1dyvzsXw0YB4XGvdyOblhDb3Jh9AcfcSrBTsPWALfg
	UK7Bh/3s2Q5ZvTCOCLQ1H4LouTBKVOkn2oD26oP1lX+GLZooFjt05zE3i8Edz2cN
	GIAIurvoh+vsQ6/Vq3+LRlFOrCTOXaNixfie5JktnZJs3A0doE0UFmhbzUJ2Rw4a
	kEyyig==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8g3ej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:50:55 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b5e1fb4ed8so4268297b3.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:50:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796971854; cv=none;
        d=google.com; s=arc-20260327;
        b=KU8PM/CIDx5wKxaL2lUCt+9P9byNnGzM/uuw4VAFUlV1oWDxWiOusBctElcSQsYQtk
         R1u3X4bF+sm0VhkrXw1RtM9RVLew0LB7R6QweKpq15W3OGI6Xb04Ik8i1n5pAGGoBerH
         ogAv9iMyauCzRngfZp6aoYODrmY3blbqmc8LOlH/tn5QNSVcmo8OUnUnniYo1IzwS1QO
         T2csxl2LzXB2SYPdplDvh5gh+yRWl03UjjOLFgHfXA/6K1wtbqV+JFAuzX+3vTM4Twtn
         LvnWAHH4FlyLxw4KkrHiCOpspN0NN7uCAuAp3gE6hkJ7jEar+ZxQHNgDOwEwavSX5Wjk
         RoaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=;
        fh=oCz6cDXqjR0ZnqVgUfREIE/JckECFazDp8B41ZTu3Hc=;
        b=qxs5kqiXwjmEZCE6iIFnwg/1eR474CP0gCqyhhQmat41wos3MSIld9XKvVdakKVlCS
         mRDvcisyfMVYCeknuwwGzYwWHjexIs2kTMcwa/fACQbKQmo2uVQ36Sztbtf9XjdamCSk
         xtwqMNHmYlbQ08XTgMdiR09ihbc01hkRlThNHvPnwG5rHmOKbzrOySMpZ91P5PscbBuW
         6ba93ZKqbazqnKl0qOPWx2vBtaCP9Q1KnqJCwR3K+vpS7/8tJNVHLbqut+yTlDuXCdsY
         bvBIRYY9Pmlq/BIrMdwcWGkUqp02APTDjIX5epfsecJccWrdcrcVAtjeBo1QZI+w//vC
         A29g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796971854; x=1797576654; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=;
        b=FjQ5xGZwt5ETLpMjR1M4l5K5sGPesrsHmcF0+qqS9839CkAia5LvB3rMIIu+gXNqgf
         x9HfGeQ+VWjMvtnCyuv8wCsAVEpPV7ezaSX+hDN1LTbZvTdyNx18+2Z78tc06NP7/CjJ
         9HwezaFTo9N6yoAh9rO/wPvkF2RQsjoc981gTKjX+kWiLTgtoW0J2qS9ar1GyHGpy9VG
         8/Dial8ALlm0iCK7OjkqOIxUhVZ/E4XQX4JhIXY5kuZA6XvJDGj2bq3hXQIXkFl/rgpo
         NAYil7+mAInbKtRdgF17xN0Oast0wgOZ2aoYIW7JZSobTEythpe7DCo/zwkBhaRi8hr+
         Lqng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971854; x=1797576654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=;
        b=Y/0WADg9fwhBhFD2d7YCGQSQHoZOn44f7nx5jlXaQVFg8h98Hf7oZc8/I9ZiC3YD2P
         JdKk1qqmUgSB9jVuprokJiIC+vXi4RYQDgoQPM1DBAptXvS711r62n7y53KPAMyI5e0k
         bQw24jIKGIv7IkubVgiwC3XcTrzRt0+kXe5OOd/xE2HdN4j61v//utFzDtoQlqiliQ2k
         6qaX41mPj3ko9mJBdvDSJzFXRseqU2Yzg/uRuPe3ygb7A3zxuFlqkA4QNFoooFI3yPfF
         b7+soGWztq+RMZEXSekKdV2BIYOVbTktq+GEp/jMKuA0mIEPI0fktM0qJL8yMHkpL40+
         K3DA==
X-Forwarded-Encrypted: i=1; AL+hErHQ2fhw4W72SuTMM38F2/8FKBQLyCilz99BPXfN4P3Tq4SDBZ8YX3n/sTX6ebSTOzRoz58tbH9fHKiCx4HPLC8I@lists.infradead.org
X-Gm-Message-State: APuU4Z/KfIqGUXnIGPaeomYrAk5DXyMZbEIHZAN5UXQ52J6YPMdR95gh
	Lr0IVPLPjSSgoiOSBXfK/NngeIZcTUXVtNOlorXJNvckgKAWeTSC/DvuCkB+SYG2/U//AEvF2gb
	peh70pQ9SXqzm4yR2tcqM24NzxNzL3adMBKKJoNtE4edDwv1yhXlKI1g57adrh2tdROyfgN2w0d
	yPV0PRwf+aLUqOSlRFkhTo4oKPpAwSCWkgV6k5uud1ZKUka/NkCmWt
X-Gm-Gg: AZFdTZf8MeSbSoMvVbRkbGa/MUZzGBKgBhDD3R5zffr+mMOvHInb/D14G/8ES6R9XKR
	4Lwas/Rts4XMqn57T8lhiUeFXkRf1n+znQe2qtwcG4Lybkkbf5Ry6pPhgDTWkxRyb9/gzgL3Tyg
	C/ch6JNuFVNIkS5LBfJMJV9fbwvw5/lj82z0F0fcVdm73AD7uefbtRR+eZbA==
X-Received: by 2002:a05:690e:1407:b0:67a:5135:14a5 with SMTP id 956f58d0204a3-68054f30e74mr466652d50.46.1796971854044;
        Thu, 10 Dec 2026 22:50:54 -0800 (PST)
X-Received: by 2002:a05:690e:1407:b0:67a:5135:14a5 with SMTP id
 956f58d0204a3-68054f30e74mr466623d50.46.1796971853536; Thu, 10 Dec 2026
 22:50:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <179695879595.3148.13010877189617951108@kernel.org>
In-Reply-To: <179695879595.3148.13010877189617951108@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:50:42 +0800
X-Gm-Features: Aa3M54oOsnePgzieHMb9GKIwSU153kohw7fLYrU1UbpW0VzuK3HEuKunNPfn45A
Message-ID: <CAPTcHHRQ7bpKP0svLvES=JN5VstO_bcRWg_RZgUxE97dTBCUjg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, quic_jsuraj@quicinc.com,
        fancer.lancer@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
        rostedt@goodmis.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX/HnoVZ8+TQw4
 D6d8oJU4kB8jIM9aucfLYEZ44uqI7puzI4sD37hpwYsitg9XJiLmPPp7SS5Efs6yKnF3CSEPt2k
 mOKexZgbC+clGwVJrq/iqhoAwertB5vJ0TPMAkilPKaesr57QWMRenEgsU7tI6EszuKvKIAFs3V
 Sqg8sZbSahBdY4xH7LZI9t2jjdSI10V9hxuf3uXTrJtQiUH8wRieqGvqcXIxcXk5KoGRRc/7+zC
 M22QzaGn3j2lpLhzHmPVZXwuC1vWT8Zk6K32yLL11cjiD2sXLKQQzMiAEFbmZymMZZDjwjwpcWu
 BMmjJ3R6bFaBaAt51Vi4CUeoC0vUQTsTiCy2AA8OicGpiqC7xTfcz9LRv0/DAe7Wf5/eXSZ7SEn
 vwe5o1In+U51zgbs4Qr9qxT6QVeUGK/RoW3WaXoQWS+n1Yjp/DMhd6oyDj680+JnZ9d4qLLOsIC
 I8vVAVlh6/puSSR9KjQ==
X-Proofpoint-ORIG-GUID: ozwJu5hMIZw-v0OTcYjSxudRQ5dL7_Uu
X-Proofpoint-GUID: ozwJu5hMIZw-v0OTcYjSxudRQ5dL7_Uu
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1b9d4f cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=jpLsrJbN08Jw4uL9suEA:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX78X7MHNCR02u
 N4cr3ZxTPNOL++5GqHd++FDeO87YGH3sNLPirQp4cXydX/Bakl+ikV5pTPz+BNu267NJNFbVxxY
 irSHJ63+IAeX7KeQzT/m6x/MJIt7mX0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_225056_724821_4EF996B4 
X-CRM114-Status: GOOD (  43.16  )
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

On Fri, Dec 11, 2026 at 11:13=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message says the SGMII TX-to-RX loopback enabled by
>   the new qcom_ethqos_dma_reset() hook "is cleared by=E2=80=A6
> - [Low] The Fixes: tag points at 5c2215167d12 ("net: stmmac: Add driver
>   support for common safety IRQ", 2024-02-09).
> - [Low] The commit message blames the DMA reset hang on the external PHY
>   not regaining CDR lock after serdes_powerup().
> - [Low] In qcom_ethqos_probe(), the new hook is registered under `if
>   (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)`.
> - [Low] net: stmmac: qcom-ethqos: use stmmac_do_callback() in
>   qcom_ethqos_dma_reset()
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This patch adds a fix_soc_reset hook to dwmac-qcom-ethqos. The hook turns=
 on
> SGMII TX-to-RX loopback and FUNC_CLK_EN before the GMAC4 DMA soft reset.
> The goal is to fix a DMA reset timeout that happens when
> stmmac_reset_subtask() runs dev_close()/dev_open() after a functional saf=
ety
> error.
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> [Severity: Low]
> The driver already turns on SGMII loopback and FUNC_CLK_EN before a DMA
> reset, in ethqos_clks_config():
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_clks_confi=
g() {
>     ...
>                 qcom_ethqos_set_sgmii_loopback(ethqos, true);
>                 ethqos_set_func_clk_en(ethqos);
>     ...
> }
>
> That code runs at probe time and on every runtime-PM resume. Could the
> commit message explain why it does not cover this path?
>
> The likely reason is that it never runs on this path:
>
> stmmac_reset_subtask()
>     dev_close()
>         stmmac_release()
>             pm_runtime_put()               <- async, no autosuspend
>     dev_open()
>         stmmac_open()
>             pm_runtime_resume_and_get()
>
> The device may never really runtime-suspend between the two calls. In tha=
t
> case clks_config(true) is skipped. The loopback that
> ethqos_mac_finish_serdes() cleared at the previous open is then not turne=
d
> back on before stmmac_reset().
>
> The clks_config comment in qcom_ethqos_probe() already notes that this
> depends on "whether the device has already gone through one real
> suspend/resume cycle".
>
> The message also presents this as a TXUES safety error problem. However,
> stmmac_reset_subtask() runs the same dev_close()/dev_open() sequence for =
TX
> watchdog timeouts and DMA TX hard errors.
>
> Would it be worth mentioning those triggers too? It might also help to sa=
y
> that the new hook makes the loopback enable in ethqos_clks_config() partl=
y
> redundant.
>
Yes, this is true.  the new hook makes the loopback enable in
ethqos_clks_config() redundant in probe sequence.

> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> [Severity: Low]
> Is this description accurate for this tree? There is no function called
> ethqos_fix_mac_speed(). Neither ethqos_fix_mac_speed_rgmii() nor
> ethqos_fix_mac_speed_sgmii() touches the loopback bit.
>
> The only place that clears loopback is ethqos_mac_finish_serdes():
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_mac_finish=
_serdes() {
>     ...
>         qcom_ethqos_set_sgmii_loopback(ethqos, false);
>     ...
> }
>
> phylink reaches that function through stmmac_mac_finish() during a major
> config (phylink_start() or phylink_resume()), not on every link-up.
>
> Commit 834c72ca306cf4 ("net: stmmac: qcom-ethqos: move loopback disable t=
o
> .mac_finish()") moved the clear out of fix_mac_speed. Its changelog says =
it
> moves "the qcom_ethqos_set_sgmii_loopback() call which disables loopback
> from ethqos_fix_mac_speed() into ethqos' SerDes specific .mac_finish()
> method".
>
> Could the message be updated to name the callback that actually undoes th=
e
> loopback?
>
This is already fixed in version 2.

> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
>
> [Severity: Low]
> Is this the right commit for the Fixes: tag? 5c2215167d12 only added
> handling for a common safety IRQ line. It also predates the helper this f=
ix
> depends on: qcom_ethqos_set_sgmii_loopback() was added later, in
> 3c466d6537b99f.
>
> Stable trees that have 5c2215167d12 but not 3c466d6537b99f would pick up =
a
> patch that does not build.
>
> The hang is also not specific to the safety IRQ. Each of these callers
> reaches the same stmmac_reset_subtask() close/open sequence through
> stmmac_global_err():
>
> stmmac_tx_timeout()
> stmmac_dma_err_interrupt()        (DMA TX hard error)
> stmmac_safety_feat_interrupt()
>
> Would 3c466d6537b99f, or 834c72ca306cf4 which moved the loopback clear in=
to
> mac_finish, be a better match for the origin?
>
This is already updated in version 2.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..e1c8451d5371d 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
>
> [ ... ]
>
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
>
> [Severity: Low]
> Can this condition ever be false? Earlier in qcom_ethqos_probe(), core_ty=
pe
> is set unconditionally:
>
>         plat_dat->core_type =3D DWMAC_CORE_GMAC4;
>
> So qcom_ethqos_dma_reset() gets installed for every ethqos variant.
>
This is already fixed in version 2.

> The comment above qcom_ethqos_dma_reset() says that "QCOM GMAC4 DMA soft
> reset requires an internal clock reference (SGMII TX-to-RX loopback)".
> However, qcom_ethqos_set_sgmii_loopback() returns early unless both of th=
ese
> hold:
>
> - needs_sgmii_loopback is set, which is true only for emac_v4_0_0_data an=
d
>   emac_v4_0_0_scmi_data.
> - phy_mode is SGMII or 2500BASEX.
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> On emac_v2_1_0, emac_v2_3_0 and emac_v3_0_0, and on any RGMII setup, the
> hook provides no loopback clock reference. It only adds a FUNC_CLK_EN wri=
te
> before the normal dma->reset.
>
> Should the guard be dropped, or changed to check the condition that
> actually matters? Should the comment also be narrowed to the v4
> SGMII/2500BASEX case?
>
The guard is needed, but the comment can be updated.
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>
> [ ... ]
>
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
>
> [Severity: Low]
> This open-codes the DMA reset dispatch rather than using the existing
> hwif helper. stmmac_reset() in hwif.c already does the same thing
> through the callback macro once fix_soc_reset is absent:
>
>         return stmmac_do_callback(priv, dma, reset, ioaddr);
>
> stmmac_do_callback() checks both priv->hw->dma and
> priv->hw->dma->reset and returns -EINVAL if either is missing. The
> version here only checks the reset op, and dereferences priv->hw->dma
> unconditionally.
>
> That is not a runtime problem today, because priv->hw->dma is set up
> for GMAC4 before stmmac_reset() is reached. But as far as I can see,
> this would be the only place in the stmmac directory that reaches into
> priv->hw->dma directly instead of going through the hwif wrappers.
>
> Could the last four lines simply become:
>
>         return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
>
> hwif.h is already pulled in via stmmac.h. That keeps the glue code on
> the same abstraction as stmmac_reset() and drops the duplicated
> -EINVAL fallback.
>
This is already updated in version 2.

Best Regards,
Hongmei Xu

