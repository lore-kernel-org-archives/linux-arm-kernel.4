Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55DF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 19:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqrD9Hhp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwRE+3mj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6k9Oo9oWKMF46EX0MmicIeEhBeVOXJuUOg/2tODRKc=; b=TqrD9Hhp6lg8wgyEkVctsL8DdE
	R/JjMNvLVutbuhuTt6XaeLVq/nBv1yUz68YKG8LNd1K6ltrmX9A3N/p+1rx/2mBcdqeOsXUlLfhpb
	PIo1nmqRIJ1qDVKMKqmkOVJL8S3BxUIB5rmwqCPyyLFRC4Q/syTj7Vuzl5hSDRJquscM6rxgwigAN
	SkmvQnYu9YRW+ro7wakDpryKbZcY+7lt4bYoNg3fJFUd3saZjIt9vcrAIO8I2lRsR096FHzEV4Hwn
	lI3gJomVP8wcCfvbBZDLVtDIeK0jMkvvlJ8rPRX1mHDM56iAgRPObwaALNAiUaD8I+jBpykJ8BV51
	A4acgmSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXNku-00000001836-338I;
	Sat, 28 Nov 2026 19:06:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXNkl-000000017zU-0TPK;
	Sat, 28 Nov 2026 19:06:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CD446122D;
	Sat, 28 Nov 2026 19:06:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795892790;
	b=bUyV1rQswH6fcrgNfYWoKYPNtSGvV691uYqpthEJuzVFjpsceP5I0vrdxGmG7fLxmVfp
	 8x6KarWj++49as7/4SGsf8nTC/Ektw53LzzeKv3+1Rnm2alhqsM02+l8vtA1qF2f6mt7z
	 TBaIJapdYCtKHbJ3GGe7m/LQwo9S5E/IKaXhZ20i6OEl2P4RCPf4SAll0W+J6HjDhAdYF
	 pGOoocWN2m8dTWuxB2h5Kpm7KJozbKJpyWA6mbJf153oHze1W91SHmvLNOzp7YiITBH9G
	 7WFdntsw9EqfMU1Vq9EyfSWeLoKrfw9TVIiE07GIFgkhc/tEzz1HDh5bAI08GhRd3jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795892790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R6k9Oo9oWKMF46EX0MmicIeEhBeVOXJuUOg/2tODRKc=;
	b=C8VjQhaWufH+ne6OzuSAxKYfFbkeWs/IiAzJBfNeciNz29oImjS5yOmihbqlzl1wFkS7
	 UL0+kfITQyohbRhowFcRxvNi4uJzSCPhhdPGYv6twwEAeM4g6wHq2fazB1N73lo0fwyA0
	 GtlqMjUv9hHMNw7pp4UtcFX2q8/S9PMp7EplDZYiCImGFBLU3V3WnRboPMouHPZc/c43D
	 C33GMkfYGhSSaluiAgR+Z05Achd8lzmf5f66qaXwe0TSAnu7E1XNnjTfxqRlb/08R8vsv
	 MVyj88kHDiGJbmnkbzalRbIn2yfzMx7vu29+/PvJz4NRiUeLPDLrYZkbCuzEFjjkmhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A67FF1F00897;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892790;
	bh=R6k9Oo9oWKMF46EX0MmicIeEhBeVOXJuUOg/2tODRKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VwRE+3mjfkIwpl0SHwrC9eZDaYvZPq8Amq4yJCXexCutd37zaOQAUXJDWvZdtHsY/
	 ajQNq+y9jEnb8CLE2TFxnosz/mKPfcYtTXujtYdu+rALYgAuv3MC39AQjLNLrkD6JL
	 nOcB0+BEGbEdPsdGMX2afn8Fo1xR39+Z1bp6MXzKX9Qn6HojOnM+9wHerQqwpbrfkU
	 6FDK3C/su/AOFhERnExnxzIe+Om8xHFZ/GAt2E1BQ4bZt8Tbuh17ra2seGczjH3Dsw
	 lXGk4DKk2gA+Xrk6dcf09UbwqLAsLA1+B7IHUTcSEF4AW7skicI4K/A1WhB2oiMkBt
	 EnhNFcSnpCrlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 300D64E1FB;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 19:06:24 +0000
Subject: [PATCH v3 1/2] regmap: Add an optional lockdep class to struct
 regmap_config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-syscon-lockdep-v3-1-2c786aa075bf@gmail.com>
References: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
In-Reply-To: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
To: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795892783; l=1932;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=spEnYeciCqrdi37P22zTgrk/i7Jyr3pb9K5mnnJSejo=;
 b=9oKYqfu9iLWUnc5mN/Z9W8YHBYw+ifC4GItAkT/lzwz6DbgKQj3QdbcXVI+HfbzyN/XwuBayA
 oM/jEMpN7I1Au9MAYe3Poa0OOSAe2Ax6/xWCFnms61p4Mr+Hl/dJ/3X
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

The lockdep class of regmap's own lock is per regmap_init_*() call site.
Maps made at one call site, such as all syscons, share it, so lockdep
mixes up their unrelated lock chains.

Let the caller give each map its own class with config->lock_key.

Suggested-by: Lee Jones <lee@kernel.org>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/base/regmap/regmap.c | 3 +++
 include/linux/regmap.h       | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 0ba82fcc55bf..3534d27909a0 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -720,6 +720,9 @@ static int regmap_set_lock(struct regmap *map, const struct regmap_config *confi
 		return 0;
 	}
 
+	if (config->lock_key)
+		lock_key = config->lock_key;
+
 	if (fast_io) {
 		if (config->use_raw_spinlock) {
 			raw_spin_lock_init(&map->raw_spinlock);
diff --git a/include/linux/regmap.h b/include/linux/regmap.h
index 6194948ff9ed..872de9b3dcd5 100644
--- a/include/linux/regmap.h
+++ b/include/linux/regmap.h
@@ -347,6 +347,8 @@ typedef void (*regmap_unlock)(void *);
  * @lock_arg:	  This field is passed as the only argument of lock/unlock
  *		  functions (ignored in case regular lock/unlock functions
  *		  are not overridden).
+ * @lock_key:	  Optional lockdep class for regmap's own lock, instead of
+ *		  one per call site. Must stay registered while the map exists.
  * @max_register: Optional, specifies the maximum valid register address.
  * @max_register_is_0: Optional, specifies that zero value in @max_register
  *                     should be taken into account. This is a workaround to
@@ -445,6 +447,7 @@ struct regmap_config {
 	regmap_lock lock;
 	regmap_unlock unlock;
 	void *lock_arg;
+	struct lock_class_key *lock_key;
 
 	unsigned int max_register;
 	bool max_register_is_0;

-- 
2.55.0



