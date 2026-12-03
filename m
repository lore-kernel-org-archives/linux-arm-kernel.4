Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F090606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=anJJqOvy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVOUMpZz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=; b=anJJqOvyKwtM9d
	oLLrdjVeEfNpo+vSvNTN7ZmwvPI+6AANPvmFVT52jy0ISsjcfFG7nY/SlKhMb9fo11fxhwhJPAdNx
	1nyLuwQ9pQ3QoRlZlTEgWwGQEOWh9sCS+kqpxELDY3nNUcX8StfuqK1DiuIISgzF7cvVRaqV764z2
	+/F6L+TiCB1tGqml68rxyLnfMPJP0AuRUJP7XxebqMmg2Qt7A/Yf0xkjha2q5Kv2baZpX75WScOTA
	At03O8Qa4CDGZo4TAJmvubN764132Cgvxf4sbbWfVbSeeiO1lTSD60xnEcE1rj+8MFb1l0383D6fT
	ZOUSmyYqFgiw0DLvqXiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBi8-0000000FbLW-2QFj;
	Thu, 03 Dec 2026 18:39:16 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBi4-0000000FbKU-3GRB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:39:16 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-386c71feeeaso67704eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323152; x=1796927952; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=HVOUMpZzD0PwcsE/cCJqXIBgtNy3BTSLTJE87h6kpRRw804r5DO/3tzChn3ghAHcXv
         STm3mBH8Ih3k5CAKC3oIAjUUWmDZAL98LxMxenY3K5ksT0diE9XaFuTf2KnXaCklVxHe
         2J23wNZiJBE/a5ldZ4TOoRxT/Srq3sic9c3wnRvUaDfJMB0p9utHWEWTW5bpq4ZMTK+W
         jInk391KK2rF1JM1eQEQNWpS5ZTX24mdONqWsWRRnEadQXePfvSvgprIHU+kYIqdvwD1
         xtbn3nb+SLXXjGQdyBKxYhkf4JEe7u6L4CP8BUucH8UbwNqdbG70zqUs4HMam1wDVEWj
         jECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323152; x=1796927952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=PX10nWOmUR2DUP76ilXXZekDmYRz/YAu0vazz0Ocxtjf73qIaM0fjfyKzNJSTmw3k2
         6f7Op6+8WO3dOLyuGs9vpSuhg9GWIsjQTJWHqinojHNNRdawWFwtacKy3+WiO4tSqwTl
         ZfNsuurvBZgyRTfb8C5m7lBdxOl+f/7ItPpgMgSjAd+3U7WnyIhwRYZ8Y//TF8tR+kwZ
         S09R45+eGcTlglp1Krygo3m1zHX2ffCcyNlO/A5Jp/jD83fxj+0aneCNnj335+xxm8li
         3rCFcJneWZlsUE7gup/Qkf95bDLGgu0svg5yYiWLpCMNzu8uNndYoRKUch9tHrXnlE8L
         E/Tg==
X-Forwarded-Encrypted: i=1; AL+hErFCHkKTcXFR1Jx/khRt9afOt/e9whdCUPjdT04Aw1AopfgbXoroYZG835kSaIpHaWgV894Fo6SkOWIFm3exNYvo@lists.infradead.org
X-Gm-Message-State: APuU4Z/PocPB6ZKcWvH4AXxOngOWaFx1DkPAGNk+8f1GWzWbHc54jueT
	dz+fQPsH7v6jlLWj5KTREfdz4DKdIiT+omAvhSiCmImmeJ0gPSf6vXbs
X-Gm-Gg: AZFdTZfDeqitMyMADFkKfkl3Kq6hfawBboL/T8e7cqchyvxH6aigB/ciTAApMkahR1P
	MeVqG0nH/Ru4ASehyUiJLJDcoDR5fFlrQGn6HrM/QAZO3FczI6R5U3yvI/IsjsL0JmYkPjXDc/s
	kACXmyTwk6d0fFZxqTE2RnjYEkI8jX2cpXS+vcJcSbM7Qfv7I4CsIdwleNOdQTMoEG08JvV4Ep3
	KrLdqElG35Fy/7pIYpYZLBObFyEfOYyb8cufbT6Dx28PFozdKAF9D5JT87g173SctoqK6viVrEe
	dYgSCRlR3zoBmgfLKjh7znxJb4Ozb0yTjGOOkwlYk+xxaP5jtnQ80G+VnWC8FPuszTEaIPMsjox
	u+OpF0x+qv34dSstBKEHeJLeJSLuORCYOFWL+Wu5+CSbahUiJCRSsv5L6qRboCJISbx0LMpvcei
	UjdDxb7z24LhjcBa/VfuIpAc/mRr/MLfpmrlshaA8DXUi9RdeAqXs2Nz78MFFG5NXFqL4BuIjnM
	Y97Dom3TToHLOTzpcp0h+AbPJelc5Y7dzgFBlhdVtpxf8PsZ0Y3zMiYG3loZ7bFygZ939tHeynR
	4+XWrVlCf0MGyoxfqWU9Vwp8gAmQIE76GEnKPUKXA8y4PGGQ1wIs
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr39687603eec.32.1796323151561;
        Thu, 03 Dec 2026 10:39:11 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm139119133eec.14.2026.12.03.10.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:39:11 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:38:48 +0000
Message-ID: <20261203183848.6205-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <878q27wtn9.wl-tiwai@suse.de>
References: <878q27wtn9.wl-tiwai@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_103912_821126_5E3E987B 
X-CRM114-Status: UNSURE (   6.46  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj

