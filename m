Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57989606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r+9+9nEL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIN6Y8S5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=; b=r+9+9nEL0IYJsQ8Px0GrSnm5lj
	NxwOlaUYFmWfsMVsASSRHGihQg6lJk+rZJLzYBiYqpKRL91pEkpU5Hr+RZhE4+uF04M8CNkXN5HgN
	IAeO1W0r2BpMehvb/AkZ+hOSX8V+jqTcIPVPePGFQ1ddpouMKLoyF1WERCTgg83MAGN4egd3n7Gb4
	c7PPiRQzizEwweAg1BKIgpg9PmlmA9ZZCeiavaLaYy54VejC6eatjtJF1U4QopWMlYEJTHDDizI6O
	S594qxQ6GIHfiIbMa32t9O3jb/Kw4xFrixv8f3tvv+sO+TZZxrKjGoNUWMIOtSssvBhtNwyVqP4dF
	yChzp57A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnHg-0000000DaAi-2BMC;
	Wed, 16 Dec 2026 11:35:00 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnHe-0000000Da9w-2r8P
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:34:59 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f03f3631b2so10325855ad.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420897; x=1798025697; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=FIN6Y8S5/CEeV5L8SQdNlV73kwMbHxpovbwtSEqPetmxiQonsP8JWFEGNbzRcT7NLo
         ivibc6kooeTeMqA6kt8GEstAxn+RdIfxg++WZe+JhS3tp6VE/lZ5rftzy3LDOIZpT3KJ
         wLXRZtxJDjM0ypTiZ0FJPLEFNCy1oHVd1QoMN/m6159TZbSje0z23oncC+19SuPQ0Yoh
         VZmpIh09ARdvF8Nmd7YXMZyZW+dMxP0iw6YaWqcdnKxZyBsl66VMMAQZaKmMdGfbtr2e
         //VyDwtzRQJynBcxRMO5MXuDj5HsHaKtnQzQGgiusPKKpan+KkutLgVtrEmj4PP9kqRV
         aAjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420897; x=1798025697;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=uWmL2N4PC7h6jTB82m/n2UMXsDSmyPpCCqnKENFYxk9yZfGufLgU0WfIcb3bwdMeF7
         uKN1ArQt1gKMNsotEoH38A+qQiq9fZjAfef5IyPWd/+35Gh4IOXEVCp18ffOTRAFj+Ji
         adlGsdlsl4zviqgK7vE5E7BcdoTM/v/0VMiNNFpq7EOGRiUQlL6L4GYL6Fq4UBTOMd1C
         FoSh+V4ZUtruIfyI2nDfOSNG0UBQiUS3BpCZ6Pz1IojcI5A3/wr5VrLABRzY6JcE9m0s
         u3IapRqx5h5l6WPjD36CzAGsHBks5GmJbVuvpFtD+D4pBIB2XGwapupfQqcDUmObbjtq
         A/nQ==
X-Forwarded-Encrypted: i=1; AL+hErGtOXN4EOwZqSR8mrV/oXIsxqoQXEeIPT8v0dLTxFHego3d2Y4T+q1lFZzALMFe3XGGwC9tZoBt7A7GNVZaHXxb@lists.infradead.org
X-Gm-Message-State: AB4q+uEOTr7m8OrSsQlBTMxNT+pKNCPF4D/waL2K5dsBHaBCmuFDESuZ
	rITduO+z/WdLhQQxDkLZyellYFVxGL3TbuBpA56UkyVnr/k6I2HUn56oMDfdbCUlEq0=
X-Gm-Gg: AZFdTZciQ6p5nFgWYP8YKyC+F1hvCPFfvdj4SdFTPY29L88F7EfJaByv40kbhWbv80a
	jg2VuMfGfPJFGfpbU275T8MmTHbDV+ZsIEtwOQ6fvmUWcBjwHUCuoJypywaNciZg89Pw/AIduiQ
	TTimV6x6UTHZ7uwxop9FjaO8+ZGtiMU7+hRLLVCRfVv0lFA7vm9B5Y47KO1xQt8JoSysaahBBpc
	UgnEdDoQEf54jnbnLPttS3vWvNM3uWzZDFFn4oZei0lEzz8VO5c9NVV+rZzzEf1LbqOg5UPETD/
	DLt/bwNLqRH3BdjeYgeA28OgKdjif9276yzynEltMFYtTJXPJLQRSOgPQlHP6IdGlhpZa9kE2Pp
	LBj1JS5F5tVnZ6LZ1QW+azhMd8g+K010LwbvxozVpUrt3OjWqLa5vX75LJgtZTzvFewl6ZlTDuB
	GSYmEiBqSgn8HZekoYObAxfclxVWayQjcjd6J3n99+dXEhf7Kr8Pj9oLMFwqKc9nTChqRb5sCwQ
	kLoO5NrPqvcHZTbHbY8+HbZp5MQjDrndFsTtixpqAw/2N/pawE6xvZB7vNOHJafcq86LaHnGGie
	b2Hy6YzPG1OfsmAOsNfOoth1V/DRETvRCsAbVZ31ECTJL4rm8vlM0jg=
X-Received: by 2002:a17:903:1b6b:b0:2f0:25ea:8fb7 with SMTP id d9443c01a7336-2f51f1b1a89mr18571335ad.3.1797420897357;
        Wed, 16 Dec 2026 03:34:57 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Subject: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
Date: Wed, 16 Dec 2026 18:34:24 +0700
Message-Id: <20261216-hmac-v1-0-c8228105579b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3YzcxGRdS2PzlOQ0wzRjsyRjJaDSgqLUtMwKsDHRsbW1APkBF9x
 WAAAA
X-Change-ID: 20261216-hmac-937dcf1f36b3
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=2212;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=/2eJ33zQB1P1FanpFo+eKQsijbCBW3oM0ZvES0BKpyI=;
 b=8X+o6BlGzSeRn4Gba1vhNURaKOg8SQlEosmQ8WvMjZpdcVFfWPrVhjkaicvoZ61y8ZdB72JLa
 Y9PKnRt3gT6CwrBmjw38fa8JnwWIFpQT4udZ5WKljyve/1+xzy8DhKd
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_033458_728787_64EEB224 
X-CRM114-Status: GOOD (  10.53  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.

The Allwinner H6/H616 user manual only notes that t_ctr holds the "HMAC
K1 address" without documenting the full descriptor layout or padding
requirements. The exact descriptor layout was determined empirically
on al Allwinner H618 board.

The Allwinner H6/H616 CE evaluates HMAC using the following hardware
pipeline:

        SHA(key || SHA(data))

where:
  - key is the block sized key, hashed with SHA if longer than block size
    or padded with zero if shorter. The hardware does the outer 0x5C XOR
    internally, so the block sized key is passed directly via t_ctr.
  - data = ipad || msg, where ipad is the block sized key XOR with 0x36.

With hardware padding enabled, the trailing SG is no longer reserved for
padding, allowing ipad to be placed in sg[0] and the data in sg[1] to
sg[7].

Patch 1 enable hardware padding for hash, it is the prerequisite for HMAC.
Patch 2 keep the document sync.
Patch 3 and patch 4 enable hamc(sha1) and hmac(sha256) resectively.

Tested on Allwinner H618 board using CONFIG_CRYPTO_SELFTESTS_FULL and
CONFIG_CRYPTO_SELFTESTS.

H6 and H616/H618 variants share the same driver path, but this series
was tested on H618 harware so far.
Testing and Tested-by tags from anyone with Allwinner H6 board would be
appreciated.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
Woradorn Laodhanadhaworn (4):
      crypto: sun8i-ce - enable hardware hash padding on H6/H616
      crypto: sun8i-ce - fix comments for struct ce_variant
      crypto: sun8i-ce - enable hmac(sha1) on H6/H616
      crypto: sun8i-ce - enable hmac(sha256) on H6/H616

 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  92 +++++++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 199 ++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  51 +++++-
 3 files changed, 298 insertions(+), 44 deletions(-)
---
base-commit: 4ea3d6cc1be2fcc91a3531626bec0a4d01dc85f2
change-id: 20261216-hmac-937dcf1f36b3

Best regards,
-- 
Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>


