Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389FF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0tsozOZP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnc3WoYJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=; b=0tsozOZPMvVt9s
	xgqtffgyp4XgakN83is1j7SJS9On4XRyv8mxhor9T0zVRdjfvyRTXezTOX/Lcaa610tvgzwegZyx4
	nty0gBquEPNxORMqw1Sb/Lwbv91Ecxpfp5KSdiAjUPHuv2R96jURWhxbNAK6Qf2MXCjDi53i1f6g2
	BrshkFA/dvQGfuuHlUYvqlpZkk1/kuyOcVMVNpExOnTUEtmLsq2H6rRu8+cLH4JoDhciqsEpNnijt
	ecUZgOtwMI0502pQwvMd2iWDQ9H8/0qB/nWI6MJb5FGTziQxx+unhfZW2oKPJbPqSaplvP6C2S5hg
	WGEoC1Ab/Cj43VyY55UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7y-00000006tiJ-2dmN;
	Sun, 20 Dec 2026 23:15:42 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6D-00000006slV-106P
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:54 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso34019715e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808431; x=1798413231; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
        b=Bnc3WoYJp3fYLt6cOXYsoVDoM2NPy23ky9bTyaq0xJGofgpd4Iz+oq7xazASGRAcNr
         XU9nUk3y2nFm0AJd0abWUBrptrdaOf3wxlwCxMUB2fXTsUUcKWhv6dq+NCY7c75RtGPS
         uwWq7PP5CFrYZmVzWw+8orrX/Jr4jEEoe3Rr9lSd7AiJfAuVHcZ6sAFIgNdd/XxO0vCU
         JG3/dRvUx6tQDGB+ARemgsG3ytNz0tG9DSxfPMOSXKTaNs0BBpW5SJeuHPAo1kWjZfJI
         gDgu8AD42WTdNYDJTsAZCO+B+alwaaAKJ8gxHtCkFHgx5tzt/V2ceODs7njRevfnqEKx
         mUSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808431; x=1798413231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
        b=Om3Vqd3eRO6jdJJl+ZHLWSKpimUtR9fu8cQJiYzXWk+Ij29wsHFBpRiXahUnXpD69j
         evgMivGNUHSO/vbMD8o16rtalTgc0hix4kSemryOvZ98QISJAaicTDGesbv4qOcjf3IE
         WQvfN160KsktUFHSXWx033bnCXfavAyyViVsM4OaCRCsvaxNc53c+j01z5XGmAoqR7t6
         YQL8Nl7397AieKOXopI06ns68afrCFPY8qY8cxSu0ZYFsTiiylMS+dpHQb5/glYo0OdT
         AXwtLCWaL0n6KaIdXt/52fKsmMhZvUGUYaN53L9Ypn0eoiXucjVeX+N37tvsWJ4lWMOH
         AkWQ==
X-Forwarded-Encrypted: i=1; AL+hErE6DGpYceActOTrY2AK4vJVEkuWOg7z2m3qHdnMdMytnUSPiP1AXwoHKJSEvEeVdhSIC9ecLEYEFrzonCUX3h9i@lists.infradead.org
X-Gm-Message-State: AB4q+uFYpNwjNTAsaDs5L7xijmx+Nn75ZUchxiOUJbkd+HhrfJV9kEI7
	Dh5emo1p2rkQyAve7gZKgYafKdhg68CQxru3NDHqFI3UX75aC7RNDlHE02eSY3sj
X-Gm-Gg: AZFdTZdwFOLKel2oEXu1napOM3FmgqGE5EDfiAM/EhiN6wid8qW5WKE+qrSt/3SEMUy
	+CWpAFY0aRloPcvduwU6VwrqpsuVYt4TAkgLBdDLj6eeAe3N2Y9UyoEYPHrs7p/TODAertNp62T
	HQsoMzyvfGs7zmtn9njCA/XSA4u2EWO80DIB8DiPrVLWW31xFS7vuvMSvun9HQu8+SloJOk+2Wq
	pGU0FLQCpvkLg1GBDmMo2QT28XxxwYkuR+2MhjMvHqRuCDkTBTYDq1WfaCcnkgtoyx1hqpvlB0f
	Y1gnCjtZcryBT6x9WJYRmtSIBMivDWnghXLUp+38ll176BGjae/3j6WetiimaRMqUeUZMQ/Y/J8
	6+vMN6Y0lB1/sbhy1qLSv0qm5EMHBwwMC9RxzzANpkNL++hU1e0kiyAB96/2RZnkO7O0YGSuOnO
	oI5hd0WaY3D+em0Qp5KTSPZl+TJGvR6cS98kEC6VDC8NUZQaAGnTYX7ORW/fVhGkRFcyMLsxRFc
	SIG13Ym+pFjOhY0bgCOIWP4JpV1peFwbV00d0L0sX+8WbFKEKTvSPA04yW0IgVBDOH3Yl+Wu628
	Vr6/YMqyvxaqD2ZY/i+FEgrXn9xGtiwAeA+VG6Ug8F7Sp26obOeLijCkn47hGcoLMjQYZFZ3mVH
	iBFVUWxJ0U5YGil3C/YoKS5GI
X-Received: by 2002:a05:600c:e553:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdb24eef57mr71712665e9.4.1797808431507;
        Sun, 20 Dec 2026 15:13:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e033bsm12779919f8f.36.2026.12.20.15.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 00:13:50 +0100
Message-Id: <20261220231350.41244-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217.reply-v8-12-sob-2@gahingwoo.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151353_325368_5334B622 
X-CRM114-Status: UNSURE (   7.60  )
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

Hi Jiaxing,

sorry for the noise on the earlier revisions (the unthreaded v7 and the early v8 send)
— v9 is properly threaded and versioned.

Thanks for the review — v9 (just sent) reverts 12/13 to your original patch:
authorship is back on you, your Signed-off-by is kept, and the commit message
now correctly notes that drm_gem_lock_reservations() can return -ERESTARTSYS
and that the syscall layer would then replay the already-queued jobs of a
partial batch. Fully avoiding that needs the two-phase submit (prepare and
lock the whole batch before pushing any job, panthor-style), which I left
as a follow-up.

(The v8 -EAGAIN remap was dead code anyway — drm_gem_lock_reservations()
returns -EINTR via ww_mutex_lock_interruptible() — so nothing is lost.)

13/13: noted, thanks.

Kind regards,
Midgy

