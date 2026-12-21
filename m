Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4B0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hx8B7s+6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iqCeKSRQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=; b=hx8B7s+619tSmW
	9Z2Xal/r1zI6w0YHUsckqlkH/yg6YaF1Oy/Qmpj/5H7HYX1m9TMyam4Tc2Yoodb9QMXJ12iRNSzjy
	GEqHRhHVYs+raFGBg0njhav/s264EGx5M6h5uqDYg+HDhixBsn2aiB4z/x5sE1ZPHrrHIZ69v64pB
	nMW+lKQ4ZpoDVe0+cR3+WCzkmgOjnOo6R4/HQ3Y72NQVM6BIP6MkQSjhW3SIyl3ZC86vsRk5df+mf
	NIDta5tfYzfsBx6e/ZhVyscbgCUsH/z3mUmllcyGS+DJU0IqxDV54zN7Kvobtg50I5O3mwBO+wtt4
	oFF3ODxz+9Jd5HDVe6YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgAh-00000008XuO-1jPL;
	Mon, 21 Dec 2026 16:23:35 +0000
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgAe-00000008Xtr-335a
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:23:34 +0000
Received: by mail-qk1-x72e.google.com with SMTP id af79cd13be357-9543c361cb3so111029785a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870211; x=1798475011; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=iqCeKSRQwSNzD0L71xwAMEO/W0dE7P6i07kaFvWPhUIIbLweYr8PRZ0GcbYRS7fVOZ
         THob/0omumNY0UhEd9wnCXXTYBDtPOY4O6wwK2Vlb7hkuk6K4Z+u/jRVyO1F58FvkQtc
         7p6P5lmhsv4Dfw7zJlt3dryYwifO6IJQkHJHIHW5ZdHcK0m8w77jIW1cywiO2ebI17PF
         hWWwpYxs1+cQyIVjlQTEUUCkA2tT2reAcC7DLLy+TNap+MEoNq4oDjxxKO9ZZ69BproA
         MJTGII6SG09hFK3R1yH0FQ9tSq1IY3j25gqQtKGpdVepM9wby8P3UKl83xpfRyFcki1i
         qGBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870211; x=1798475011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=WU5FMqs/ZEeI9t+QK6nebOvj2iBTNeay/6E9nhZc17wscBoSDIiGVBkuOPQm0BJThN
         CP5ycJGG/92bZoS665EcuCu+b5KOoAnFuoo8ZnQtOo/1U2WGzG1OkosKxw4mpKyriaUO
         BSdXsXWh0MD32XAsQld9OSXUzBV9520S2OW5hUMpcirgHO/orYzgcLg4g4+Rj+audvkm
         CI7fYf7pDl/fXr4ztooOkGppLRSzGopy6I5J5blly97geDbP952KHRPOB9JV+bWJDoMq
         exyULCTq3++FNcwJuhjkv0Uu4TcZzuykgxIfThiEsGBetMBuQpHgN16dpvLoE1Hg8pOC
         iazQ==
X-Forwarded-Encrypted: i=1; AL+hErEAVljmnOVXk3ojeu4ChZPXKoPHmWxE4tOxioOKOjnqetlNBLAVJ7vpvEALAz8DYrvpaFpzYFHIO2EZ8emINS4X@lists.infradead.org
X-Gm-Message-State: AB4q+uE/VyPP1ZIifvaWuDq1clvuyKShozgJQrNhhQ8QGWLqwk0QzmUX
	cusjA8Nf/N44XZv5fCH2FRDFheFN6oLMzqMykwOQnGLiLWLWYjpG0IZmn39GmQ==
X-Gm-Gg: AZFdTZcedenlsXK5Xb3HqRWe6G7LpHSzVtBfjTS5fgf8VMEpioknBr1XaEjWzSHOxzS
	U5LSq2++XrJshPxY6nenwPCSO9TwjoxP8dxr6+liAUJQ1nkWQmLGDtALoHWNVOfCAvnsut/1OwV
	wh0wNSUjkVk7EbwFujzgp8QNtkxZX0c/haymnlkWtqdt7E6JEwBc6Xs/jNFsi2ECSDOPpq5a4VM
	/mq7n2KJs6St+W1l6GUBirQ5UCmKh9/BMXQ8ibe0fHUCnuuTJHLDVlnKTGMhwVIXqQUnHOkDK/5
	XhzBl4XlGsSX+OubTTR1Od5cXCt4XxW/TiQKCGvM757gNqMaR2NAMZ8jrQ+byAKmVM+R49iSFAI
	7WXL1yrpi1/5pLuPDuByMHa9fRCW28R1Bh4kwvey9X94SSCjAhSkBbpATvb26FedVYVmIfdH+V4
	h8lvN8PJChfPF/G3vp0c23CGRD3GUqDPe/JaxIdT/qLns73hmm7Pwz1OoNl0AEuEg1unm+nzHWx
	vl5SorH5Vbd4HZHCTDWaufUWYaqlSYUnqEkndcvHyZhGiud4miFpFXTTAlwmb8oAloh54nzY7/0
	S4vYyAYqOFffEahjkRtXUFfWakpg1pJ47+ySTk0LDyDMw2Qc6VnRj6aPmYK2gmgTMOMZedKntbK
	xc7MURZSmqAm7TFMFHGDrokrsncY72A==
X-Received: by 2002:a05:620a:408d:b0:94c:9869:262a with SMTP id af79cd13be357-951dd4c0e1emr1361543285a.15.1797870210999;
        Mon, 21 Dec 2026 08:23:30 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef405b5sm57660066d6.34.2026.12.21.08.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:23:30 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/2] media: stm32: dcmi: Fix two races
Date: Mon, 21 Dec 2026 16:23:24 +0000
Message-ID: <20261221162325.10775-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012201.22580-1-gyf161023@gmail.com>
References: <20261221012201.22580-1-gyf161023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_082332_767823_E21DA361 
X-CRM114-Status: UNSURE (   6.33  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please do not apply this series. I submitted it without sufficient testing.

Sorry for the noise.

