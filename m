Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51443606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j5Gwb7CF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBzz3pee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPXWsQPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=; b=j5Gwb7CF73dBxv
	j5/n0FzMOKrUHGclr+DdgEOrcm0IQQ+KlG/MQtjzpHDhZmpm2LY7ihKbMZfh/JCbLaE76JgQj+Cb8
	O1NvK04SWvMqH9x0BdzxhMLr9bUEvJ8OXnzBhYESoJBts9tmOUPBYWpg1iV3XRZXj3AzK6QfvQUyn
	XHJNqIutA1jy7CRThF91mlWbz6S3O8c9fGCz9vTdEvq//fZinYHrTBSBH+BNZe0uKkCrE/2/QOCga
	ZlhIdWI5m/WBjxtby3J4nHw5l1U1u5pCqnz2Cje/LAxIG/JS3R8XxVsUtzsNf/dlFKvp/LQVgP7ot
	tRsAcyHAcrmcp6LSEgKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmXB-0000000DScp-0oIJ;
	Wed, 16 Dec 2026 10:46:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmX8-0000000DSc2-3vhN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:46:56 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BJGJ3828071
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:46:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=; b=JBzz3peeVxBSmT63
	YxaHDqCatCHEPJCM2aOiJ2y7UacZh01OuGkUej27DAajLSuCTwKXYzbIhrMYOWJe
	YgqhQbiL1/0nZAsEgQj4+92bYS4eIjwxiM3QCl/gK3LQAd/q09b6Dn3PPL4bEPAi
	HPU+2Lu4CVdBRCRAW3PaXdlw5pjfhEjWLoHmVb6i3IjT/cAJ8cVOrgmX4O5CCdYW
	QtWXRsTeEEOSAZ+MfPbBy8kL7Qn+TYCqq+a6oAQ6T3uTsgawCaHZR0whOZI12gxp
	OgMLzqAFnUOKVlJxPT9nGJ9rNQva0ZWLE1rxkeSt/zDqOqV8ZmbPq7rn+x5YZ07d
	wCzItw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3hec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:46:54 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0f1c06332so29542167b3.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:46:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418013; cv=none;
        d=google.com; s=arc-20260327;
        b=RTyxfQu1FSx3n8jLUsbrhNlapr2T0Nw6JYW3DegIJQD/UwYMwPLp3uWLJRpPBiLztp
         pMBZlVP4PBNoFhsKNAMWEYrtom2PxSQuYQSo+lUTJMS1zEs5RP0wCG+Odr/e9GG/I/WV
         fHuGuu+ERLEWsbezrS139LHTQZYoBnUluoOH3m6Z2P9xWND9fJhEgy+bq7havE8bs8Ai
         n7Zi2M5ehpSvOeUY8sSbPfhyGm6/9DyoHijwP/PaUb1cdarajOpFjGEblyMSg/oBVWG2
         WB0AndOhtfQX5GXG4T6duH83eFOOw/GtLI1W/pv3JNOtj9POAA9fOUmgWM6Adtbcz2Kl
         yvlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        fh=kwHy2WBCBGxjFm0vuS850UfQt7SqASxiGcNzoWA5Pn8=;
        b=I3GAeuUtSRlIvK/1yalILAN6zzfx5IOK411j/KluLmp9Ljf8w6pZ60gT8LoaIen1Fh
         7ui6KSJ8LOIvjE+czQ6/3rCNwKksdqOBfkS2HBQf1kCauMdcQstNojU6zq4O9moDXJLH
         GVXtisSHdSocPPITzwK/ipDsnq+urfCCFFf7D5a52SaXyoNo0Eguo0k3OuquaWFPcvcG
         1HPAhw6G4zGuiCCDLDSunVsDY/Q+BuxUJJEJ8AJMdqFz1bUny0Fbl6Po90WRUL9nEh5P
         yGDJ7t4C7pX63PrEB/n0hd16B89wMbqZrRrMqkCfFWQ+5KelrwSDbvHO1G6VIkiGE+Xb
         CXcg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418013; x=1798022813; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=kPXWsQPdV3j5gb6fL9qUHbH4cEmisTzR0rhFCu7RHogotgXUIaYVD8N0yx0/hiZh88
         NDlvtKJp+o6OJpXH3c8C48G3R6nIZFC7l6qbb6vETtG049D37gO/qSu9/AWPV7FnTxro
         G/CI21//BnXKGAvRf9gRUJU1hbcZIt0tSNtGbqFbRahhdwTVv85ERQNx4RIpn527WCRn
         rJG99qyZlSXn4wpf0qk74Qpk5qs/an4h/n/9j4K3r7qFPyV7TB9WxGghEgFSA3PCsgVR
         13smOWOvmSyThDwzcKVrbNLcRLtkBMQW9Wqte6M94EGzbVyu5rC3GvhdhI30r6SE/XmR
         0IbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418013; x=1798022813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=LpG9BSw7UKNdKhjH94maHfe89dDQsy2WRz7tiDF34UnmweeJGLkOY5ZM1zjvfSVSOA
         SUWAkPPYx+lQRHcG8eMd9xOINabl2DQu9Y+Yg1yZo/wsxZ6BW1jycePs/bV+gGxogqeT
         Nu9Zq5Tx75Ebgxyve3klRqpBUB4lU3JDEU+I2/f4EVSYISa31DGG1NTQcmwMe/rc9nkK
         5DMtlkGNjN14W0jkQzz27nM7g0KEXBkIEpCQ+y5cYnijmjSADkF2nrONNKRhqgTMCLRo
         2kh9S/PewfT5GWbssX6ltOC7Ab5UxL4B+t4LktuvqePOscJXk29vJeJF60mOTcS+BiWO
         PL1w==
X-Forwarded-Encrypted: i=1; AL+hErFg3y2roXG37aiFpuhashHKJWFHo7/oymUOW0SxBPZNxFdeRx7pYB1xFbk8YEv83oYUAG0Sbe60sXZygt6B4dbj@lists.infradead.org
X-Gm-Message-State: AB4q+uFQNrWDeHBO8xJ9D4SIM4yXTQwuXqH92IIfbi0et7yAKw6IqkBF
	ve69Tph2bediSiTlK5dQ6aaJG+73MKX6YNokyeTaUG0XJeup04qq/AHn/BmXGkGp/cJIoUdGOaC
	VVDLMZgRMECKdJwQv0NnMsgf9wv4XrUhDv4r5QVnowxtsWfZnAoIF4uVZEkFFfAZiAy2GPTIUWD
	E/RKhb6h98RsxLKLlBOilcVEH14DqnqyATWZrXre6qkRf22ol6ZsQs
X-Gm-Gg: AZFdTZc9iexg8n3t/vnGUYQVUgr27pUqtjnAyaZkDoIGB0S/TLLD0gABvD6N5KK+8zV
	wYXlvHgwlP53kr+ubY+d7lK9eR219jaakpV6/ws1iewqtkO2oD8NxFlZcMHl59Diye7N0qIttWg
	9fRuA6WCgsvUzdIFdnWu/8PnE50nuBfngvSUMv6xS+O2bq/VJp+NIzKoOiWqtQCM7/s8ON
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id 00721157ae682-8b7c137081amr5361907b3.58.1797418013181;
        Wed, 16 Dec 2026 02:46:53 -0800 (PST)
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id
 00721157ae682-8b7c137081amr5361667b3.58.1797418012759; Wed, 16 Dec 2026
 02:46:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com> <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
In-Reply-To: <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:46:40 +0800
X-Gm-Features: Aa3M54rcp8RYeFU01JZAhR15i8PLiKoBO3WbGDl9g3KB6l6gvfH04D_zSzUpsvw
Message-ID: <CAPTcHHS8=+qfho+B++x8Y-kh=bPeT9c_4Yta_Lp=vVjhssYjeg@mail.gmail.com>
Subject: Re: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        lorenzo.bianconi@oss.qualcomm.com,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: CB4EBIRlJQc1xYi3BHrkB2iTKzguW8AR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX7fzQUTiS8kz3
 4z6kt5Vw0mTtilFqLBRo1FIiTYlMPY5HQfVZCXtS8HO30O0SlL/upfYqewJxnkOFNdfoKTqSTpX
 pXbHd5NkNJIL9RXK04X0uVS53bJKUW+7HBI4C8Z/IYgtaJZf1HZmgMyIPGqrPG/LARlHbO/E0a3
 gTUl2NvHxSQHAYbHGQlnI9VGiM0Y+eue+UiXG/NfTkYlwht0kC3k494UsHbXlKZSNZPWWNSgdbF
 3OO5Zkzbs4uCMUr+JKd6PRvT7WF2mx2n4xPCKcQMlk57ieH6Glr6fQna3TIXl1QP4BheJYvTW85
 hvcQ9xejrfYYGvMXRHWJYIvywFUWwC9dKpHnPt8MZZ5AIRPZrLlJNuTVOHZAfZ+UPUHED1afZmv
 VpnjI41c3ZtzdvBoH3C2qPmSqHCRPC+IJTvvmyh7HNfj9z/IImZdorsUSLCD173XjbFmmCzlt1W
 XY45qXvJEj4mNXHSKcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX5JPn7eSndCCL
 v0G8Iy3Eb2kiGP92wIaBcpPPYNkFbnxaMv9FZPADp4vGrjxX9YJByz/MIryvTa2luOflzWsOqZF
 N5k8S5yEUtCeWFPM1R5NQUVGZaZssDY=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b226c1e cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=SXL7rjNRmSH-GGjPDFMA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: CB4EBIRlJQc1xYi3BHrkB2iTKzguW8AR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_024654_980022_8B453F26 
X-CRM114-Status: GOOD (  18.79  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:24=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
>
> On Wed, Dec 16, 2026 at 02:38:12PM +0800, Hongmei Xu wrote:
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
> >
> > Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback d=
uring DMA reset on sa8775p-ride-r3")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
>
> I've given my R-b under v4[1]. Please carry over the tags even when
> using b4.
>
> Bart

Thanks Bartoz, I saw it, I was thinking the b4 would cover the tag
automatially when I sent new version, but it didn't.
I will add the tag in v6.

Best Regards,
Hongmei Xu
>
> [1] https://lore.kernel.org/all/cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5f=
p7rgyldyn@wss2madr4xrd/

