Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F63606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a1SLBF22;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jj0CPDPI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MmMirF/Q1DHaP0NXgw9uKKNwgA22SwK0zTbxNvZgMxA=; b=a1SLBF22qTCcby
	y0u46YF3ITh5ekf3HbHljD9QTL8UIJM+jz1umN89hbQXmKvNeNyADNNJ/5eJHW0c70BZGioYxaTwh
	Qv/DHbMii/3lIo2R9KhUx1Q/CBGkKB3FRPpRy+ycZF4ud35nsq8NYZhB8+PvPXbChjF0zkFQ8ILhU
	88qrsQjx8tmQEjJGJqiBZuvEBc26oAZGZiyr9Gk5bas/25teZnknOZ6KJJup02+eGtzRgehcX9kTz
	JK45m6Ijp20+mx5MJAZFH9yvk/jHfUvl78tHhZykzm/0aRPtqEHjHBfQpeoXaJl3712ozmFV3yu9R
	oxDFDHOpQNuN6ThaeXpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvW0-00000005z9m-19CO;
	Mon, 14 Dec 2026 02:10:12 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvVy-00000005z8Z-1Aku
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:11 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-71ad5f20016so1813836eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214209; x=1797819009; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MmMirF/Q1DHaP0NXgw9uKKNwgA22SwK0zTbxNvZgMxA=;
        b=jj0CPDPIuNSI5QxVWMP0rgp2SadvoGwApEtcv4r8aURb4HU2oKHYuzmWYmBcWuxESG
         +qMFSwefOTUaJYtL0FSy5a09gr6ZNRQOViZ6PhbZj1fMRR33uP+c33/SG8lwmP65Tc08
         JENLm69bndySkZu0g9WZPnNLjcNhLdBHP7151M+lM0k6cXu0nbC2gVBUrmFAfV1KKIfy
         Wjcr084qquLMaG4M7YmmQC8TPe/ZBunMUJz0tCJi1NTIJu+CAUDWfCDcsNH08qUwzgne
         LjgV24M/Fh+3jLyhkNnwlDAKaiJ/OtHUHOAz/Z+SBDaSOnvmikcC3WiROgAXgdl76TvH
         0JUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214209; x=1797819009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmMirF/Q1DHaP0NXgw9uKKNwgA22SwK0zTbxNvZgMxA=;
        b=AV3375yrgawPefIDMXe99lDg6FLr48vUXO/msZvMSd588gJdCkwFm+V7s/YuHR2et8
         Fq7+R6C/tmd0wCRIapNSyM9jedjpGUO3Gmr7bBGPZ63M4ZUuWpKqXKHoMMG6CdXfVlod
         E8CTxFe9CRquBwxC45CYjY+yEZj3v18sUYVaAk7vSpB2cmL1hFnXev5OOFYC7X72eixN
         QJPv2PnrN9ISDq2FSleeUp7KSbIrodJuTk6jWuGDoaOGev9PNFvwHpoMvBV8fUwRz4db
         INF0b3YvDMoVriHCRDv+HrfZTaWchvjR7yVelC4mkeNO5qa6bjyo0lflX+ZvkWegaGXS
         oTMA==
X-Forwarded-Encrypted: i=1; AL+hErG2JVBPgSMrY8TStK3xwbIZLuJWBKXn2rZSm+5RxN3ELEcDiBz9BYyeYsOSRQqnYscIv4sSkAwJ7U+kEWJRWJXH@lists.infradead.org
X-Gm-Message-State: APuU4Z/ettgmpPL41nngO9MXPtbtmyxFVob+dXtmzW+u7JA2tffWo4t8
	sGSNev3mmtriBbdIXy+lDGrFENabosnuB1NcZsS972oBtE7+pwFM6hUm
X-Gm-Gg: AZFdTZeX54pv8547NacpPbHaTHKWsaEgNJVxNzfA7rWy367yVXVEBJrUdQKpd16wm7p
	jDK7JkdzigmpYcqfuDj7HxpRuofLi4oh3gU2FW11VMwrbtKjYI992cJUqgsBjrSW4kWMAmYb9cq
	JsSWIXZYMid9mvCAlojxl4CoGMJzurLw6JYLUQ83+mnrQ6reXajT5ysTA8o6ph45A09kqH4BnT8
	+Vw7yMgOfflOKBafu6+um3R0uMGynyZThhPOAUghNx38+wKwqS+SurawsIh4Q9V3UCujKaB7/os
	droGH0d/KBcHcg7mPU7ZwIQo7HGF760reko0IDNCzANu/2A0BMrc5/auimKIPlsuh0uKV4q4zT+
	4PahHTj91/6xZrVOjbcc4ha58aaFyk7hxc7b4mzDUZmIa2jzjovFvPTVq3lh1sy0lirOZU4/RNs
	aL8NWtGIQSGaiTsAtZ2mY3nmgDI90KaE2FIJRBz3rUG+i7bsyMuq8WOLKg/dHn5DRB49lD4zQoJ
	CqWg9Tsi5+boP/tInojHnQCNbUK6Xk6D34mmzVhfXDGywGdNjyGBdgh8xGY3K9ik0TXTGwpwsj0
	AWb/k5sSRZAfUUL8lqcDaDaXMiY5AE4CCPpv2x1pX/+WDVViF/8r5Jm8KLwhcCZ23vF/CG2D0rD
	aAvku+yqFagrtPLhym8f6EtjQUBpbPw==
X-Received: by 2002:a05:6820:4def:b0:71b:416d:eb26 with SMTP id 006d021491bc7-71c6236241amr5244248eaf.24.1797214209287;
        Sun, 13 Dec 2026 18:10:09 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm6366735eaf.3.2026.12.13.18.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:08 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered
Date: Sun, 13 Dec 2026 21:10:06 -0500
Message-ID: <20261214021006.2367399-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
References: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181010_341845_73C5433D 
X-CRM114-Status: UNSURE (   5.11  )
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

Applied to for-next branch, thanks.

[1/1] mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered
      commit: b391f427da84

Best regards,
Jassi

