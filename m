Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CF1606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M6gc52Al;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1PpLTWK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEZoc9ne
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=; b=M6gc52AluPmdbt
	gGCbLa6IjJ2gGKXGdbQ/YXg9Am2N8NLxe3CTf8Vx46p8vPQHr0xqfJ4yxvxEo5g+YIf0zF79R3Xh3
	sGSx4ONwdjsIjomHfKys3swvzJh/5RD5LwOSIWOmJ+VcF/I0MM/SmPayA7yqGs/8onmc5wk98lSev
	iTKFBbDd6MWH84Y56BZ32bpVTsseMXvEdqCgk+FOA0XZnPrzh1JyDxkcYz7/4fOTGcqEe3y5b+YEf
	oueg3lrC2gqV+9wPZLoDSD2Gpla03IYp4vMPGA5Hkbu88MbjDk6hOZ45Gp7tZsySJ1OhIPiReiAEg
	tPTEU+SiETPnveDUCRFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmsK-0000000DVac-11Fw;
	Wed, 16 Dec 2026 11:08:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmsG-0000000DVZv-3JDJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:08:46 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XI1W2646119
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:08:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=; b=K1PpLTWKZBf5qlei
	9g1q0HndPl7WGsXh9ySVgz0tD8AnbfT0T2qUxzTQtgibxTgxtmuZ8hJkHnSDihi3
	l3Is2ehhWlroLNasVIaaMSrvwKjj/M6XzpmaHL/dgfx5evefaVEvryDzOQFzKz2/
	Gw+lUoE/S3HQTXvI6LbHC5yZ40aYHXDVebhqfeQ7Q6Jv8nfmhlr4Q+L0ivbYJZYR
	8JoMvMcvm45XXauhlxy3If+3HY6U9jZzTcukL2I4YVGMq2fcf6mV8yV7ThoDly9Y
	Hv432QIgKf9qflYTLYZxYqHLOB8+5na5qdCQPFN424Dpx/nvGYPu85APMxD8OoSH
	utMOyA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46ghsn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:08:43 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc48fbca26so256059137.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419323; x=1798024123; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
        b=IEZoc9ne1uX32sISFDKoTIW3dQEW+U4HynQf0Abu6ZH10K619DicqO6fcPzrOJX9fN
         JYRWP/CM2cLYQzowIRTvFuhW9y/sepn/xLnuIx1jBDSQKtOK5l3PupLV/zch+1hDPs4d
         DFP14prfPiXfve0i9vkUuxGEgoRf9gsKx+2DpUQFP04ztU+qZo/vgJXO8lWalCqrq2ac
         YrNwrBv+lMDCOKupsXCDJ57iTPv81Asi78qVAA449RW1yH7O2I3K+1erhNdFodSVUk5A
         AjiDbEHKc4sNsS3lAp0Gmjds6LRYD4qi5ePXpFQktuwnZt9GuRxB+RELT77gf2gkStdk
         f2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419323; x=1798024123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
        b=bfGVpjuejbVb0kjEV2HBd/FJaP/cNU+k6A6QDU9MU4/3TVD4rymRPla3QvcmNC4WsK
         mKsBvccqCXyXIcMGzH7mV5wDuFcXge9sVt9b9okWQhqDMvHqhBG6N1EunprTPWiGp0+F
         f7wQ7a3VB5/+Qecu/ke5HuNXrjO33ymZJJ0JV8WE6d4HJ5Z3BR4afqjT8Hsv+46ts4g2
         tWgOODsjp/v7JUN5Mh4xHyNP1V2yMR0yGcgUMQm0B9qkXfLsiuzwBvJUAAQejM/FwJZw
         6ywSEhs3HRxcV2+x1RF577tK3cgr5SH/J8OHrEZ7NjiyeCR6z8EF2NVW9PhjAYdDalFB
         Vgjw==
X-Forwarded-Encrypted: i=1; AL+hErEH+j0UWj6NfhaRyWKKaU0g/wrw65FIDCinRm6CAIzvD/dYXY+qcbGj+qlRfbD/zThww7YVnbRco/wp2VIGiC5P@lists.infradead.org
X-Gm-Message-State: AB4q+uEHUlG5nhg99GJkL2lSwtQUAPaTt62EQoCbO/Bas1Ja1qYZoeG5
	hqOe5jEf1BrLJkdoQ0/HLnmGd1c8hxHRoaNTWg9bvnkvdMkJC7DBT36ra5VQBs3Os/hZ7rMECb/
	II30Ow52qKOD0X3d7YBmjyeAM8TIW6v5j1KMuYbi+TYuj8PoKMPeA6do+SPPTDL9M5HJQ4XGMHf
	vB/pMvdiwSpA==
X-Gm-Gg: AZFdTZfhNnbrZMV6roSmH77PbZo4k1SmTJUbgosPhfzBiPd20dEfL/iybxTn4/4RYQm
	5IoKSEqUxONUNXUKxUypiaSX+IDI+q8+BeUBQ0vRpEvjeEdybEbzNOo/Fza0REJeMSpjQz+iahU
	J+S5h1WbTz+QW4wEgv7p1DO3Qjem/znD5rKDLqZnpfrTa+Kbza9JQfC0brOUk/yIgP5jmrQHsjZ
	NX0Mlc7akiCKKXhGheGiGOHhpa82o1McGKtpn06eElg71fbw1zj8Rl4Ew/AH1QAX7cUVQf4zast
	pNPD53lL4q6pGXMDeM+kj7DEKDsugOBFzGhNaA+4itSIgx7rvYfk0D/LW9vwTvTOqxqoE1oWHw3
	eRX9ZtFAbIfgPCRKVSqBE3nlJgOu/kqY2O7Z48PG/vVxCnTwulZ1LehHLyoCWvc+n34dWN1I9Oh
	inSr+NP3RptTI=
X-Received: by 2002:a05:6102:160f:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7dbd251f3femr497714137.9.1797419322871;
        Wed, 16 Dec 2026 03:08:42 -0800 (PST)
X-Received: by 2002:a05:6102:160f:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7dbd251f3femr497705137.9.1797419322341;
        Wed, 16 Dec 2026 03:08:42 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm4895535f8f.33.2026.12.16.03.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:08:41 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
        Masami Hiramatsu <mhiramat@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Masahiro Yamada <yamada.masahiro@socionext.com>,
        linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
Date: Wed, 16 Dec 2026 12:08:39 +0100
Message-ID: <179741931722.16139.8228337106984083079.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com> <20261216064457.101474-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22713b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6vTdB_si73LppL2W0vMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: l02zwdxoJ1lPjoLoywnu9PKJN7bqXQGI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX+HX1Tikl+Rbd
 PBrus9URxUCbSOvVkpvfqAewHiwsvLUfJtRFBCFay5LSSW6iYofUiW/O3xfd4I4Yi3rx0twQ8oW
 ivOkB6gA+PBfZ/s84XJQxziducxgnO8=
X-Proofpoint-ORIG-GUID: l02zwdxoJ1lPjoLoywnu9PKJN7bqXQGI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX64kyw+GoPDds
 8J/dVYKBtLvzlYeTorZvdw2ZZFzbvc023oeZZgF3xjYzInIVP31EAfOcWinhdKbbvIIgq+cztBL
 dQONON2uZ7XhhUJPX1fetv5ZhwdpuVm7msnhVq0VvBDSGsMoq6BrbMKEslMRAjTPykwnO1CDrV/
 1l3KlAD4PuFnx4+MjbGu39Pi4FZ+pvvlL3ELV+FMNMBHVYaA9biPCc3AGMm4UiWMk4qdCwxghR+
 NjWlxAXPJnwZ3Xmk2y+1w4LJMWY3ZwJwg99W9pUOTBeUlgiXBxmJislNfS2h4phRJ5ezCZePANJ
 voE1XsNba63VM54vxXUvBF/M2arISh360FQ+Lof1D3fyjYZcDj4tKeowqnT4BjwfSG4SrMU1Hy5
 tsyEmM4YYp1EeOVkY70fRK+vYXYBjHls9krme1k0D1YAMiU+pjxS3793UZXKIEMQfGYvxdSsMGz
 INYBCA1+KB/XKceuueg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_030844_940656_57917F44 
X-CRM114-Status: GOOD (  12.98  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 16 Dec 2026 14:44:57 +0800, ShanShanZhang wrote:
> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
> 
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
> 
> [...]

Applied, thanks!

[1/1] gpio: uniphier: Use raw spinlock for register updates
      https://git.kernel.org/brgl/c/27791b886049fc664dc2cb1cd517807f0895450b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

