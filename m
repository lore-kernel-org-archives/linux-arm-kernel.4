Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B631606A6BA
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cy6mWk8U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESzJh9YJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PlhQfQQmATHEYsEJBo9P55/47fvFel5mJEmfKNot8Wo=; b=cy6mWk8UACxpjB
	Q+1GRwnNc2NzzcmgzOvxXXHTDKnIDarf9GaAmittp+KHQ9qidKw0Pw36qCP+B/Vd8BnLlKjJenegu
	svd+L2yg5E/v+CORNiAZc96R82IPemKyDkp14icXEvJGNQp1rLZR+RfglmEVWd+njIi+EUO9eh74C
	d5cljfiGKODubme2PJWDVP9hqLJXwHQFmer3evvmhsKc+TyMd2LV15yzmR7oTUKyoCWMJfdWSM3M8
	NfT6qKIPalPn7spJfeins0vsK7xOFqLjj53s/l84VUwOzoSixQDLeFTLAFunruNPIxgjgrgfCU38/
	7fL6ukJf0uvPdMlbGpUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvgL-0000000F6r6-0IyE;
	Wed, 16 Dec 2026 20:33:01 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvgJ-0000000F6qB-1Na1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:33:00 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c566cf8359cso13764066b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453177; x=1798057977; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlhQfQQmATHEYsEJBo9P55/47fvFel5mJEmfKNot8Wo=;
        b=ESzJh9YJ3EOcNGodJbh2gLPo22A3//AU1QBEwC5bAqcKm+SRvjRhskk90j8iIs5uhT
         Oc+nKDctQZstJ5mt5kbaaX2Y39DXi5vFb1uXbWIkvHqgVsgb4hvX5feH72jeW0by+L/B
         SbUbAE18JLJYdn2TUyNQ6IVkaotunPOdeF8bUnRXdWrJ2IQBfXHGt4Uwv4Yk3xQsLC2t
         0ChlZ+4sdMS4wyygIY4RdGbcvHp5oTJCCn/4ZAta/eCphRRIwRSq73g81fT9io6gStyn
         FDpzSuwCu3rGxHSnrJEPYn5BLvis6o2EYz+5TTrNfTmiCz3gQ58y0QKyGvfOkNlOWiVL
         m0uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453177; x=1798057977;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlhQfQQmATHEYsEJBo9P55/47fvFel5mJEmfKNot8Wo=;
        b=NEW7ry4Yz5K4VRHL1KG2S8l/OIr4tHT3XaTsMHhP47NAfHwBrqMmZapa7rl1+SPw74
         RMyBa2WJpO41oKfV9cCoNVLd1Bj1E6dtCOJeKeIxjRuXaKlc9c2oKsSPdRCcFDU5hW5T
         JzGbYS13MzFvkaTpyoBDYzAbx0dd7fJz2HYzZgVDk7mdSZ+ST1x+5VQcnZCBzYYyrLbw
         g5qM3eQoCpPe/FJaH4o7O9nVQD5WQQl1wfP5BbDZBhNOcmEFWwH8iL/tFQM/tfgHVP72
         CAET06aoJ/H4AGB+71DiowgBtZ5FWl2lMcMawzMU71+n9PYthKDGCxDKwRH9wqH6Q9B/
         zlPQ==
X-Forwarded-Encrypted: i=1; AL+hErHKYPl3VorJA0zBfKfxx1Ky5YhulK6LibBv42NONMrUuDxe15MRTPRlYCVDxgWEtQPyCB0QUTRKhdobU1O7vZqp@lists.infradead.org
X-Gm-Message-State: AB4q+uH+YRuAkGk5J8GMHsJHXYce2gVCGux4J0hLGKu9tzRF3mQbRa9C
	BhHvgNqT+C9xUwRHhY3z9aEB+SOBf1T/V/6fKTdLtj0QSOSL1EKhGxlC
X-Gm-Gg: AZFdTZfAQFm3mdpVCmVnSyS2BTv1fynUTgN/2QiCrScekFt2ZiryiBNCYM7zGd2RshT
	MBqFuSUzFfOsL6xx+iz0Hg7ak83cHTsbptftAJqN7oSBQVTSge203M4OtjJQt7UKNaO1tzfkPWC
	ow0fLRypFDPyrpXhMc/jalbr9BERSHtrON/SrH5pX9XWwHAyXuivCdApIbgN+1qzv30RLuROQbd
	K1OIFFuZdPyYEbdKA4iyh4zcp0QIv+UL4g68ja87qiv+R7fLw0V6MT+xDEdtqYtS51Mm/HHp59M
	phWBvDWssQJjt9GEOmS7yIZ2zPYaxAcDDgpBhv+Cuud6fLDcBi4lAxBhGi+j3PXMKtgP5HeNhnY
	KOgvmElNFCxEzF2KSMXzV+gIKMIV9fugQdZUS7dyicjHFD8RBPFyODTg1hPcEjEdwWBlIedVkd4
	1SAwgtCYctiUEjm8wucH0l5EzwTl7KAq/SZ3u9STdB/x72GIorTbw8xn+4xJhdo1vbVP6mNgPx/
	LcpoeD9+vbu1ZIXrtMG6naPbI36zNAY0yiQqArx4g0mYwkmuyn05Oqq10TFIpEynBmVUss10ygW
	WoouOXu+YVCbEfImVXGYz0ohrzg9ygxva2skCSu7+pkBuI8lAi3LL+aTFpmUZYFybC2+
X-Received: by 2002:a17:907:1ca5:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c566e4f30b9mr329616766b.39.1797453177163;
        Wed, 16 Dec 2026 12:32:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93502sm113254166b.20.2026.12.16.12.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:32:56 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-bot@kernel.org
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed, 16 Dec 2026 21:32:56 +0100
Message-ID: <20261216203256.124252-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-271556@kernel.org>
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com> <sashiko-outbox-271556@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_123259_377290_82D900BB 
X-CRM114-Status: UNSURE (   9.95  )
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

On Tue, Dec 15, 2026 at 10:58:17PM +0000, sashiko-bot@kernel.org wrote:
> Should &nandcs set nand-on-flash-bbt?

Yes, this is missing. The vendor kernel on this board reads the
on-flash BBT ("Bad block table found at page 130944"), mine scans the
OOB markers instead. Both find the same three bad blocks, but it
should use the on-flash BBT like the other BCMBCA boards.

v5 is reviewed, so I will send this as a follow-up patch on top of
it, after I tested it on the board.

Wadim

