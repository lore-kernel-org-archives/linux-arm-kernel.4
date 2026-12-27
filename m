Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD392606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 07:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q6re8DOk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUMcWX54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=; b=Q6re8DOkfz8gC/
	cQKXRw/N8OXZdxNu/D6I0ksDetG4Bifz76CMz/b33KymV0/JRlwcGP/+92IPx/nz3oltOeE7Db/qj
	FvxuqQAQ9iClwBxUNwthjqsi3cPlkRbPbV8c38WfNPN6GG/VZ8J4FVjAcbjG4T2TmmnHfF6F+qHMC
	LrBBqRMIRmHlY2zxa+mHtkEd55uOWrxFBMIfiwzQTKcJNi4AcCWZUkXfVk4gVKXu02p55r7rgqP8k
	wpIdDXU5lI4+nboUU1y3iTQbHGO/T2CtPtG3Jxt5JrdpKLMM/XqG9QJbUXHOlju/vGc8KTgrTEcJE
	PZiOJ0FSMZhKu0RjfiGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhics-00000000Win-27Yd;
	Sun, 27 Dec 2026 07:25:06 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhicp-00000000Whz-164k
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 07:25:05 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so41224835e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 23:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356301; x=1798961101; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
        b=OUMcWX544N3YRpe19wR6qJgIbgRgKcCwn4g1Mk9eQMgwUv27kfi42bAiFTLcA+Db5x
         QB0Dg0V0cBoR74Vt/Jlyw/vyHOtwOJ8i7NSE98LQw++vVnSgSXy+HOwYDW6xC810Leja
         IxDStVEhIIvuVDs+cyiK7Sn09ghk+e877b94PRQcQWWnPIlNT9Y3/Rj3/xjm1Hnp/JDq
         t0/skelhrN6gP/DhVZmbRwbm0fC9wy6Lsd4S66nI9cXtfAgGu8OsO3sbWhDcbDkWDp/j
         8KtlIOpo2LhOLcSLEj2x4iZHu5g4TNw0TBWSQ0wfr2+MkeyEXTkriY1TX0tBlHcCwsKo
         9BMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356301; x=1798961101;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
        b=ersENZIKkPEBXOFBYvF+Vw8omhfQmOz1ZYnNXVILz4PSRMbV4dYdhqypaSqd34PsZ5
         Ck4A4MMz2vx2idSbldde8YzhHgtNVuQTEK1Reggh/IWWrCSjQN/bWFt9qPTbtwifprVV
         hkNs6EKWkKHyJHZgwEk0SH1Hy+6mxmd1UGepi/L5UF+kPTBG4SuxQUEZXvgvBmXbzRp7
         8DPiIF2k5IIfB0NCoe9FaW1EXlxwOtHq6gAPpD/234WxW0jV/L3il10QTj3UwVD5Z2vy
         NryQYVkTQ0beQHCONQa0qTEAJCJkk/IKrYy46cunqZpLguM/btjoznZaqofC26MjXgEI
         yS1w==
X-Forwarded-Encrypted: i=1; AL+hErFsWMRdIzJSz7r8O0HE1qoa5Cfet39kJMr0xFg43uRjFUXuoXxT4Qr+85+Ubb2gnwa5wRRzI2rey5riK7aV8Zk2@lists.infradead.org
X-Gm-Message-State: AB4q+uFvfPQjlFUzMJGWk66vHWySqxVvUiaNuNCpKbuDI93QwbnpO5l7
	AmcTCrILsCxug9lHG4ABnMvYwxK/CWV3C8C6eE3gMEljDuH2Y81GOdOo
X-Gm-Gg: AZFdTZfY6S/rI8+lObIbXXuM+FQyoIPwpE8YZqORXFvMTvrynf1S6dQEckHSqX+WKDe
	D8u7ZE2fOiAwj/pFJxUiuvJComw5XXZLnnEVAlWGCuTKN+By4dfPq+2hYRoOnnrLlP/zxv0e2kt
	6UNmMVSTY4cmGxxZBsYXwEbkxDmrbU7kz6ngQm/E/TZV43sLclON+Hwf0h9QiG+0pvDjsb2AXB6
	Z5QNtEBQCLKWZXH6HkURWUJe1aWd807uOSP9+jJ5IRRTysOHT2yCWxKzHahbfZQOidMtGICGtwv
	FHSnG2VbNtQs2Yqd8lIBr7e1Xpoxqo/BM/GDRFg9rrpCHa73bTqlQ4PQ2IyhSbcnkqoduhXhYho
	mzLKb7d9er+2EECcO3eDvTDatmOWj4mnI+2VpBYUfDXzBoMmbaSKGIZdIHA5y+ptuPgar0tCVaM
	yNXZ5txvEBCyIsg9DJvU4UeZViOk3NtWoZggd/jdhvPeSOhn6/9qt/+FrASf9WKDXoYgrMgb1ni
	09U25wiNvzb5NCJbZrJGQSd3E7cElT0dHO+YbzDOW6woqCG372x7RbhIJPqb+ctxYyN62hXyEr1
	PkeSY2Br4ny568jnGMfb8Mtu99L8XcG9Je6bCrW1mTdzG0BJiaL7vJp5ySjLqWbbhM5Ti9OT7Jc
	JNWrAO1nqbGHEsHHBfYgHGLxNxW3mTI9hwMTUETk3C7mWH6tDPHtPC4OmtZTWlswkAv4=
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdcf8b5779mr273835075e9.20.1798356301141;
        Sat, 26 Dec 2026 23:25:01 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52855318f8f.9.2026.12.26.23.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:25:00 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is used
Date: Sun, 27 Dec 2026 10:24:56 +0300
Message-ID: <20261227072456.1858-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
References: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_232503_364247_09F24D06 
X-CRM114-Status: UNSURE (   7.11  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I have now repeated the measurement with this exact patch, on the same
Orange Pi 5 (RK3588S) with 6.18.56, dragging a window for 20 s:

  time in D state (wait_for_vblanks)  0 %   (0 of 1916 samples)
  longest uninterrupted wait          0 ms
  waits longer than 30 ms             0

Xorg logs "Disabling kernel dirty updates, not required." as expected.
This replaces the first note below the --- line of the patch.

Regards,
Yusuf Miraç Üzümcüler

