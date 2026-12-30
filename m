Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85441606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 04:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mx/CghBd;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=Kb03Mihf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ufKB5ypg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6bw53xaUQUmxnRuK8MeCI3GipYkj4b2lzOfz2MJcXnY=; b=mx/CghBd6ay8jd
	L2N1fuXw1XdINdLNdujEXwtWMS3ApQbeaAcoGUvt9mVF0M62myilFWCFl79Hzk0wLBaD2peOIuIn+
	MnlHzWzY4Gka3oQUTTvLHIeMr4Uh7ajt15RXx1zWWOTmGRxvKY2nJcSN5m/UE8k8jijcrEmuhE9Fb
	qQ1Aefj8GM9jb69bIcWPRE4lBXKCHlaLStO3gkTeqdo5ZjB2NYARY8h0Nkh46c0l4YXNMoJhS5FI3
	vJ1+bYwGh/GAXlOIceit3g5PZ+SmxJl3VARt0B+MLtp9silZ0B9WwErJsWFm6g80c+tC9IYjmWlsB
	9WYaXB6xgPiAWUaiC/hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xil8S-000000051rY-2dzY;
	Wed, 30 Dec 2026 04:18:00 +0000
Received: from fhigh-b6-smtp.messagingengine.com ([202.12.124.157])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xil8P-000000051qv-2Nz4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 04:17:59 +0000
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 810C37A0137
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 23:17:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Tue, 29 Dec 2026 23:17:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798604271; x=
	1798690671; bh=6bw53xaUQUmxnRuK8MeCI3GipYkj4b2lzOfz2MJcXnY=; b=K
	b03MihfawQLpRCEhvredBWShzpdlkWSwTkY7J9+eEKZ+IegcUusHFGGfTroqu/EJ
	cBuaFxVnwuHZcmzvHUUji1aTIK3aD5hKtYWGnli3hFTR7pfYU0xvVUv0VgYRUy2x
	ikqyE7zJw2IYmcohtdrnHK0MeRV6xCaz8gf/sCuXXuSW6Ig1V12vlBjzqd6vcgUU
	Z1dVYDzlqKg6k8jMoZ1fTN0lSuB5PJdJ49fq2RPR09YZDywSh4V7bsrF8CvwmCQu
	TDBANnHfoTbbRRUPDr4QNRd5LfCs/GBLdhDcI3JN0HnTnHNriMvb98kFShqDNTEk
	ZZt9qr4dvNjVRJZOY3Kpw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798604271; x=1798690671; bh=6
	bw53xaUQUmxnRuK8MeCI3GipYkj4b2lzOfz2MJcXnY=; b=ufKB5ypgCIMth6ihQ
	7W9dwUkd4V1rDnQKpxXL8DXmyIYUVIyJ1/F9jVw3pA0lZiPXt+hEtHWCuhW+qEs1
	zVrK3giY3qTpuFtTGvHumh7CK9ZWoIMr9O3rEOnAwFZf5uBcPuD6yInJxjAJ+yLe
	8EyEccCZJZn3fcm48gA3FRlKW1UYNBmXXGRzD20BtRMnDsFHYuTbGCbUanwTQxj9
	7RBqPLJVL4tjfK2sKq3d/SmPTs2DHRMOYb/w8tBDhqb2fQYGzDbAe/nFW6BcNWrf
	LOUHnEcY0V2LHcAox3845NxVTMUkHffBcQMAz5m8ZhAzoVtaSG71nA94QzSEiSA7
	giQAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798604271; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:dTiOdBIcS73w0LSl268gow0JFYW4FtCHUobJWVFgjZfQOZv
	I0wR/CDp/d7vkOEFFZNoK673EAsQ2IMN/EriSfjn8lFgLIBi+I+Rek0oPi/zWp80
	UmSdRe29AjPVQnL4NB4Q9+egYu5R0mtUWhAi4T15Glkk5tjLO2OvWvnC/iAPtUJy
	WpzXQSk8hncLF6RIgWYsDmxzz4sQkduF+9o6PRPi2DbDOt8R01f54okE+eCO5lYv
	aD4BjmuiaRnvoBSFjcDLRUFohAUVJSF/8uWaLrK8pfi0IeCO6lkIDZpV8UFCb8xX
	iJRlzqq/5XWzn5zZf3mUUfafTPS052C0W1i8ucA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:H5onB2OtWYxxb7qiB6tYuOG4Qc9mVIc9cz4in8nkoCw=:5mdyO1th5PjKLPlpOUsa5U7eySZywABYdYurGDHw5I8=;
X-ME-Sender: <xms:74U0a0rnGMbQT-bl8oxYG3fLsIo30C4zn_QClY0fT7ZNN6KXAbvtIg>
    <xme:74U0a7l011i3891wAiE3jgJjWS05EQGpzPyYvlP1z9iVj8f25I15J0_h5UghTDJ_5
    fHpw4mV5VPXHbhQPPaRAQsHc0py_-eu1KxfrjU5Td1ocT0L7Xyzqfij>
X-ME-Received: <xmr:74U0a5ju000SxL_ea79nrfne0AJck9jrkEwUIPt3CKYMjt-4gP3wF2uBgYKiJiP9KGNpqgJAGYnYGzKtnSNn0x0jsdIvOvFxmHErmC7tEA>
X-ME-Proxy-Cause: dmFkZTGfTDD04MZ65zszD44kUAsN+2CAWVNpKT5JeMn45SG4BfikLM87LubW4FghvDilQm
    5/MUvAL9HXm6nbIh2IBiWg6TrF2NrZEmAeGo/+7FFIdnXhqZLHoQeaYM5jbUraLrPguXlU
    RaiAC5PeeIZIY4tQOFLrcahTW8ts+7y344zxRe7OO5lEzJg4pRhDMI87VlkTLVeBIiht2r
    3lzfMlrKH87ALXmvaI30NfRdsM6EjJvckejqjqeWuYEH9RwoKAwpB5VoR4Xef+PzpMYiUP
    RgTpVJ7ukVYTtemeYZwwdk4I0U469t+/mTcHXxmxvYa929ykMC/q0NxBU5oEwnrojsldfO
    mXrsz14/26ZsKkWirDgBpWV6E5nrepYyD769O3DGr3ohFoCy5AWVzq3qHfGcr+jPJOjuz1
    blAzG40R7I8NKQtP77ofDQ9dIUyEjsqpJPtvCUXBAnxGMmX+T4tFt0I1V8f+AJliB0xGF6
    d/TvdOToxBIoiigZ4tyBYNdmnaU88RF+iqM0auHNduxAfVpHxuDfXsd8utLl5eaEu5Jva9
    k8x8ZjNO1sfeqenbQmaBBaMlTG7653xKwcS+qJ4cVi0HPg+CpZsT4EFb/UYop1MD0xhVo3
    vXAnHSA99NbZJxLys3/r4hy9SQ1ftJ81ZrQ+JiGlGH+tL/ui4SDTEG2E7pvA
X-ME-Proxy: <xmx:74U0a6XwOv2kRlvMClii9gIEkJpcUx_nrsZQ3k8WT9S7lDSiCvAOlg>
    <xmx:74U0a6tWXm67qL6vTZhjGeZTPE400qbaqIBb8NiabOPwVvKfY7ykoA>
    <xmx:74U0a7ZH8Til6lADuy9EwWXoZzBbTphePG1iqTjNRRPMIi4IJLtILw>
    <xmx:74U0a76o0rezvBACmfEaviTIqP_QKwMvbyjwLglczRbnxsc9Gyta2A>
    <xmx:74U0axX4DMVCoHXPj6tT9IIOafl0COhQ0OMtT7fjOsjqqf8mlt7CohA4>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 23:17:47 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Igor Velkov <iav@iav.lv>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from probe
Date: Wed, 30 Dec 2026 17:17:24 +1300
Message-ID: <20261230041724.3140293-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv> <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_201757_824401_AC409FEC 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 13:29:38 -0500, Nicolas Dufresne wrote:
> Applied, thanks!
>
> [1/1] media: rkvdec: Do not keep the clocks enabled from probe
>       commit: 3c51e909f29f03ef409e2a914f75da87938062ab

Hi Nicolas, hi Igor,

this patch hangs RK3576 boards: the first decode works, then the board
stops when the decoder is runtime suspended.

The patch itself is fine, but it uncovers a missing clock: vdec_mmu in
rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.

Tested on a TaishanPi 3M with 7.3.11 and this patch, only the DTB changed:

- DTB as in mainline: hang after the first decode, 2 of 2 boots
- with the clock added: 60 of 60 decode and idle rounds passed

I can send the DTS and binding change. Since this is marked for stable,
could you hold it until that is in, or keep the clocks on from probe for
the RK3576?

Thanks,
Jiaxing

