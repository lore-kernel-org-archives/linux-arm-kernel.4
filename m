Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3ED606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 08:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hGVpb80J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwSTY3/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=; b=hGVpb80J4TW92n
	YdX5eMtK/3Uv0m0A42WXfX/XlAKKKiLfU8EBT6ZIRywRRAk7SKJjWcan4hkxXwKDfWck6Ko7hwsX3
	un/648bniubEjuHolJTbbNS8nipaT5BVOLTehd5Ki2ZqSfjHAd2rbtcscqP2Qjno+sFr/3RDmdmPj
	O4OQkr42Qz90Z+7tzjKxQxfhYhhWsd/MOAx2sYHvNhnWaOwg192vxXkYqi1Hai7drQFP4iNESVUhH
	+Qrz7er6GaUKo+lgy/Wqvh5VKbWCYLZZUonvv/vs+UYnNB6kuJgbY5mT2dXOu+fREFlesyd5b2KIV
	X07N4PnhIhFA9HWqVPlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaP6-00000001hP2-3LNY;
	Sun, 29 Nov 2026 08:37:00 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaP3-00000001hOK-2ovA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 08:36:59 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so120077345e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 00:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795941415; x=1796546215; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
        b=VwSTY3/duVNKWeiOuknBgrsbvvHWz/R/3FNIeWpbohe7rDZ9B/q7kReHUj/jLY4CQp
         gSOsToD101/NMlvQjcbFea3TTRPwCk9gkS0GJPY2riNFFvodFXKcb89tDiN/SLR+2tys
         zf2GrJHK89fRNGJelAoDE2tWd1vSRXyBD1WX4v1WXWvLc9Tlt+iB0OQhSaeBbgp/BytK
         N+L113ED7isw5dpLM6lLBKooTMgmrLoyKUii87LFPlU/gBXws8hN/Fdh5VSZZ12qZrAE
         cWrGvusuMTVUKDul204Em8DwO5Z7twnjpa1men2hG9/gvlb/46Qg3Px+jNO7YF4t5uHP
         GMdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795941415; x=1796546215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
        b=FZnhL9c/Rq9azVQi+/VGn1rj9x4yORE3jfgSFJThFQ6ZtCszvyNbGwYGzaTha6MVjJ
         FvTQlmyhHX8Id4ZL7+iw8hIXC68pglf2JFS4mvT4W0oqSIwU/lh63qwTSxe71kzKl0ao
         z6GpdMdTQ2D6GJMcLWvUnqXH7eneGGXvRgUB80vkgGRcdMf6rRGC8wbUJlfJVBC8jDDN
         zLv6zjYCpkJbJMAVagZUYpH58Hji/894zj44l8iGXhPmBwDtzqo1L4Dg93KxjcG/a0+w
         LbjZrxhFv6zCSPD8KJYs1EqNUlTITW5eH8F1TCpU61+U/W35fqwr6ZckFB0LrxDzhakQ
         ySCg==
X-Forwarded-Encrypted: i=1; AL+hErGcQYwe5Ygs/5NiEXIUOwaXsW6uCRz673d1Ww6VdU0GBLbfrdR+ZhCr0u/ERUYpDmNbPjBC/Xu1vqAYZS/WXnaD@lists.infradead.org
X-Gm-Message-State: APuU4Z+NvvB8HyKlnfm4JgfgfyC7tOPRQEKcK3VyAhJHteQYBQ4ne3Kw
	H/3m4P9AVfsCzyU9p1DOQiABxT/BH8qZl0NpQVVXhUy9B+iwgH22Cgvg
X-Gm-Gg: AZFdTZegkc2I0ShulpTn1aQ74dPHF4KxxKT4bSq6CTy3RKCx4G083A6K4Nuj5Fu8sux
	hH0/R6tC8e6rSpbgsKwQRZw5hmSa4PnuYygqH58+dJY8ywRjmwt82EKDyKia6DYN+7AXFLrcNdB
	10aFVeIuj8aoXBb1ORzfX2FQipZXsZCFWNKrbmOzhJ361cWY1n5h3iQLpU962WhbqUzvaQYowVT
	unkb4r7vf637eBU2even/zHzd2ZdT7tuOn72iZMNnenOlF7wrepcfSCU8xOPyQ23h3FobYjD/5c
	cgAHDqPu+tZDzp4LGc0OjoTE22HWEiBT9u3Hi4Knf/HOjwZT1E12mWHYLiEGoCIVANd099t3AfX
	rA1OnqmPWnpdT0QXFDc1WpbToScK9jUXethGi/8xdTCSRorlYr2eNfSWY07jE4PVqEl1b1tLsun
	gbbSjzxXc9jzNVBfKNd6ABxjoTr+JekBC76/X19M5Lkf21jJatwaJv0w2zn1GdNCwptU3fSgiQu
	atW+Z5jtMYoK12vFYxLFXdSRVpWjy4qN8POeRZ3l/6VXoDWmmxP14yb6wY7Of22ImwTp3unrKYL
	5S/ZAuQ7cqt6f0j4tbV5Z9+puKLcI8jZDN5m2w3juoAqecc1NPNtyVaTa+amcoXnd8Epkyqcpoq
	U
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr600487305e9.11.1795941415111;
        Sun, 29 Nov 2026 00:36:55 -0800 (PST)
Received: from zeus.localdomain (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm690151435e9.0.2026.11.29.00.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:36:54 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
To: sinha.aryan03@gmail.com
Cc: alexandre.belloni@bootlin.com,
	bcm-kernel-feedback-list@broadcom.com,
	florian.fainelli@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH] rtc: raspberrypi: do not mark the file comment as kernel-doc
Date: Sun, 29 Nov 2026 09:34:53 +0100
Message-ID: <20261129083451.351446-4-sander.speetjens@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104145844.32361-1-sinha.aryan03@gmail.com>
References: <20261104145844.32361-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_003657_722323_25F2A89F 
X-CRM114-Status: UNSURE (   5.62  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Reviewed-by: Sander Speetjens <sander.speetjens@gmail.com>
--
Sander Speetjens

