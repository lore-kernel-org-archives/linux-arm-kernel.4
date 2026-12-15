Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2021F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fb6Yzprt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhvO//MY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=; b=fb6Yzprtp6iqOj
	1iLVdUP2jaO/f64Ejbk1X7N9jMUBiYxsGj5eZkSCtWWsNvLtYymR44GUPPLmZ/3fsn6xgLXUZ9Yy3
	OmRG1OjJwU0N/WKqEGpw3kePxamNEaxa8EBDlrD3SHRlQq4E5Q0qAsf2cjg53Z26JQgJQzx74dxhN
	Ks4sbtjuyYDzEpwt+gR4qHcz9uNSA2PV8T3YQC0WCzJ4S2a22/g2TKeI2cYiTSlOAUnQIeciQv9jD
	a4q97y8G6JkqopmcgWigFCiKcQNH73XJpqnJk8rDGK7OUY2/cjfc5zY+vhGSE6r6uiZNHxs/FsDX5
	xeoQRg9HGxOzbA9crUcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4d-0000000BEa0-20Mm;
	Tue, 15 Dec 2026 17:12:23 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3X-0000000BENn-0Iwo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:17 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38692f62b22so1838866eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354665; x=1797959465; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=KhvO//MYmlO1IXcSj0sI6kmI69seiK6lFkwG3uCLX/sgNfQ99yj9QXX7aICESfv8Ct
         QM2NwfOV+EPSTxN5r5A9V310E7uNoo3YFibXTIWOdLmP67bLfhXRXoXfShwmvlA6OYq9
         08Hj8/AQRni7wO/wbhYHZmG0Hq2Vh41ZUKT8e63r1PuYJmJy4gD1jqM6ha7YHRnPo1o9
         EqH9ypDip7X5sLIEklb86BQAYQZahECW6IIm1dJont/8Lb4GnMPhX58jJTfi16NdFcFR
         bRn0e93dsx5kLXrRHgM9RB2oueA5CTIwrkYhoKkYqfFR0mzGflcOAWkEzJupCgOCSFq1
         7jyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354665; x=1797959465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=mLGv6oKL+lxE4MIsjLpX/ysduFLOCk3DAcYhLgXDutlQqjtds2fE/Xis3RTjGUgWEK
         p6N5uXFilvMtcShnE1jWl2SfrnBfqK33BSsbzcsOtM97QITfe6YoSUB9nN0J97W/pexU
         GxWn+ZN+sLEgQbOfgCdFbLk2A1Mp7vxNk2F8F2vUQKvtKLYKJDyfUY6fOg2T11Rim0Y5
         k7ygrCdZCJrbYOUTHLOVqxD3Q6jsjmcoLJMqRIt7fqBkgrIgG+Wraok7uU4rAqWWv+Ot
         6dmiPeh/l4Yc2ZpLC7zhx9KPEPf7euLn0SmyAzT2Rxd1/WYCfYXuJD/Wz8Wk7QmDiUr8
         X9ng==
X-Forwarded-Encrypted: i=1; AL+hErEeMJQZVHYxxhCrFodgHvaCtrHwhFOdM/fPWz4NZvz+s/wbfC4XGO5IlSG4Qb2z/+Fdn0ngj5otqpIGpf3pX44d@lists.infradead.org
X-Gm-Message-State: AB4q+uHxhGbX/OlqiIYySQA9dsDknPFzfFHiu0eG44zdkgaCMRR/3qHK
	CuMl8xITxdJLQcX2QfKWOz1KIfykrljPKhLFcuvtNDYS5hf3rNMKfYL2
X-Gm-Gg: AZFdTZcuNhUugv+dt6ARCWFRpzFV+0gORQMqERyUE6CkS6X879qwWBdHi/QZk7W8oPM
	08u1wfbJas8ETmwIWfIx1XxcIb5tlVNLa5M4fOFY4/TsOShZuLfnoaJ5SKKLMbmWdVjP4BPmH5a
	EZpNwtOncPu6FztkjZoDrHSPwCgGUlIHD9H6fxwDbT8B7zcuCsQ2r7WCyo8D0wcGoEjsxYTByZz
	HtX9ESkdzxk4GXKut9/3aMfP8iBrdGqfsgoSQLjvp8PTUJS8hq0DZJdu1MptVQRYJbHJ8R7ymKI
	qA8v4kQGM4dosLjmtbsqCvPrYDDSMP6CjY7XNBF4ERG+DXUf9vmohnFHZAsKbSDgZoKbwZ3kqoV
	rCtM9zGACcG6l+ToSFqUyzr9MvYlsIJykLtGNMC+wweHHBd85y1A1JEiCSPnGmL4Q0HKgxC/dFW
	jNT5e6l3QB44D/epOJJMLIMAKF594K3KT6rZimc9ayePTe+Cxhvw2YwZO890vACH0qm1OgVu3Ih
	UzS/sqD0t6/k7mwJQnQvYYS2WHqd4uTIcVkblMTQfZgJo5eUkVgeKX1xtn8NbkCATaCw84p7hEg
	jvfsuctlgNtNxaS93ZEYfWPUP6go3oFjro72NqzO0K7c3Jq3YbqsVBR+4A/OgoaB4O4SLOcRkr8
	=
X-Received: by 2002:a05:7300:f692:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-38a407cba4emr4331142eec.5.1797354664698;
        Tue, 15 Dec 2026 09:11:04 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/5] media: verisilicon: Keep the encoder coded size in sync with OUTPUT
Date: Tue, 15 Dec 2026 17:10:44 +0000
Message-ID: <20261215171051.2074901-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_698984_87F9E8DA 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:00:54PM +0000, Arun Iyengar wrote:
> Setting the OUTPUT format leaves the coded size at the 96x32 default,
> so the JPEG header does not match the encoded frame.

Hi Arun,

Tested on an RK3588 laptop (VEPU121), v7.4-rc6 plus the laptop's own
patches, Sergei Khomenkov's stream-limit v3, then this series (3/5 and
5/5 applied by hand next to Sergei's min_size lines, as your cover says
they need git am -3; your lines unchanged).

With only the OUTPUT format set (NM12 1280x720, YUYV 640x480), G_FMT on
CAPTURE reads the same size, sizeimage 6768 as your cover says.

1/5 (a format change while CAPTURE buffers exist) I didn't provoke, so
no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

