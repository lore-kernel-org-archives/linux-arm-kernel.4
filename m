Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B26606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oael3pX7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7FVGbxF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=; b=Oael3pX75Y6N9U
	+uzLQtmLKrZScwROQv1YBibgX2weh7rUVbikRU0WzNnCrRVukLW1aOgPiyXVnpGfWLhocjkdAH02H
	nxzoh7PlpWWOdAce/SuoO7yKPI6b/N+ncdUQ1vaFCHFRCcm8afd4HTr8t706HBo6HN5Ab1iyokpl5
	Pvhviv9YEnc1AYE8cy0W5RPdPlCzDDX3zJ9X7mHYYO7FTugUZ02Bg/i/DdtdCC4VXH8Ky+h2AzhNI
	0cdURe3ccr5MOdE1HHYcd/EdkjXPISYQe/FEKghW8rJeQiBkuHo3y5aWabaYdnKCYMFiZHFlORk4O
	QR3sOdJYKrf4jIA9JXow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgBz-00000008Y3L-2nnw;
	Mon, 21 Dec 2026 16:24:55 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgBw-00000008Y2v-476W
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:24:54 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94c71ef500aso338144485a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870292; x=1798475092; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=d7FVGbxFW3sfbIQWNM+DPl79RoWzGX2HcAdjmNfLsJ1B47ryyAEK9Hw+SgxmPSIHjy
         GFHxeTtBmoPVqIAHp78PjEE58pygwEYR23Ff8dq4YrKJ1Ky2ubsJwR9DCznUSbsYBJkN
         EVBts+25DDOYQZ9unPC7wlBV+pZ6F/wZ2Rph0vxmZZck5ny91fME7LrHoA85FOit5gpA
         fv/n6X7erKxC552eBj7GtOWz5JJxiD+NToid2wOZ8BxM0f/JVS48XTWgZa7sAFQlIwGI
         zsFEnJPaONmW04gaWZkTWvIhl08BD7IGZs6CeA7GtI9vDxZGl2CPqM8zS/zsZP3H67tg
         QvaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870292; x=1798475092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=1/6rRLPdY0qoiDPWw10iqbaQ6XfjJWFRJFIVJ315l7obuoLbJynbsRKpPFSfxkc0aK
         LCmrRLie3eqAjEW5XVpyH14JHRAj2UtXUR8tnyax1Sb4JAwvNg8oZ0sLKpOPAX0KoFsO
         cpus/NeJKTOTrX76t16oTLgRYZ2ogkkoKy7iu7zqLLELqZ67IxjgMEvEWEq2suAzHDDZ
         kvIA1DTfuf2tc8iiWGXg/Z2Fp1gfMMXOidhAk30IPOzBxg7crytYFr1vG+jHUEFAD9jH
         mfs9A1qKdi+rm4wt37sTy74FIFxO0iSnzLYfmPt5k4lvF+P1jq2CA1xarMl1N3+W903y
         +dwA==
X-Forwarded-Encrypted: i=1; AL+hErFeOJCjnClDMzkF5ga8cPihfj/0EjV/PGWQeC7CO8VksCezhL6wMHRX22jYR2IsehYUX8ghZZzQSQ//DMjIgBUC@lists.infradead.org
X-Gm-Message-State: AB4q+uGk/79kjO3IPQvCaJA111LCVf8Tw1yWtcKJjlfJKUlWHpRjgRQq
	3YUfgSUuloW8ByY+F2AFUznyIomgKDeuHJd7veMZKJNOIoWJF46XZWBi
X-Gm-Gg: AZFdTZek4KijedT5hiitX1r1NCabcV0VVGii7QfQ4ZWCuz+3i8Dj0KtnaBrDFAgq3Ll
	VXPbnVNl0my0IiHWZ5N64dfk1c9a9KPk/DxDtAbvkCe8ulGAnFjZWIt1hSAuB0cqtI8CA3SHKK8
	MyWrm+0sMQr1JhGWTTBcUVG+Ujo40y40f58qwWcbn0k+91iyRoZN58D69zoXyr74EE9/5IvAv8p
	cDn3HP1nEA/PH/kUGvfJ0+WgQ8jyjRNd95h878c0yiBjxiTCRih3L9gdS4opBL2MdTfcvJ8+Qs5
	5T7ToOpTBF87AzAWGDRpcpNnsoQUwmqJL4N5FOAuzPtvvOl4wAHxXFe9cgFsFFrU4GhQoVwkUFU
	alVgoDQtUoCHQwWY+9AyUn1uuS4NMF0oQQridKoztlomwVM+VcdK0dGopraig5sl6heJRbrlJe8
	HnPyp10JQzJ91nmqntodxWOu45Tw7dh9gzaMybdFpW59OrzfiFOidBF4rg3zuN4NBvVvFedrhpy
	5Zlf/oMMdS5GPbAWTxesOFP5er8P5gHsqsSF7/+UPd9AV7itXI0iqrKJ0/+kTx3HUfAjSPvtJWG
	q0M+pazsHN4W8ED3x68pUj61UcFCmSBtqDSPayNV7lEZorlgC1eB6UoYjqPlyjUcPQ7BELrx4IB
	bHcp6T/VMqmJ4nanMMF+0NFnHD9rFjQ==
X-Received: by 2002:a05:620a:4004:b0:954:2a97:922d with SMTP id af79cd13be357-9542a9798admr649953585a.3.1797870291563;
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm590924785a.42.2026.12.21.08.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eddie James <eajames@linux.ibm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 16:24:44 +0000
Message-ID: <20261221162445.12083-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012052.21507-1-gyf161023@gmail.com>
References: <20261221012052.21507-1-gyf161023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_082453_018069_C2BE947F 
X-CRM114-Status: UNSURE (   6.42  )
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.

