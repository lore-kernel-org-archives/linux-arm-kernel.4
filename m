Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EE0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jlaH/aWe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxI0IXnu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5NW3O0Y+X2hV/3T22Bf+G7d7aTCUH1s0ryAyFBLsWBo=; b=jlaH/aWewQXPjW
	b8tMJCRVOVhjzmC31EqoftzDg2NU1j4Jk3wi9xG4jXTSMWaLxAAsMWsOmjGnJDnyo3MWYGMkeDV42
	h/S+zYF7ia6ao4OZHgtLmWMwH4gn5K4jlUTTUVL2CkhuDxKHQPxM3A51Zm6bl26Vztot1jORur4TD
	7SqDwwyIJUFEHogmuJqQHWT830SGF4iqfk89vzZflIf3a9PeqdvOqrQJEdQdHv/19nMWKJOq4X51g
	WxA37kWHuli3dC7imEAJnV2XIEgp4xPQpJzSduLJgJ/56EY9QgAvYwOkchYpYlE11UJMVaOxqvrEr
	FG7N81hW9XxiPoiuiJNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVT-0000000FIGl-0qFo;
	Thu, 10 Dec 2026 13:48:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVR-0000000FIGC-22Om;
	Thu, 10 Dec 2026 13:48:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 413ED4178D;
	Thu, 10 Dec 2026 13:48:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFCC51F00A07;
	Thu, 10 Dec 2026 13:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910501;
	bh=5NW3O0Y+X2hV/3T22Bf+G7d7aTCUH1s0ryAyFBLsWBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PxI0IXnuDrmV7JTCvBmek4Ael7LEwxOtBKaGVT9VzdRmwf/JwuKPsHU2wrB5jsRVj
	 MqyuE6JUqnlYJcljZ4NQaH3o9vqweKN2TToYPgTMGqtzm3GBDcUzFGIaUu7hWlBJv0
	 1nK2T2OXyjhEW5ndPKf4GoXqcoUdmL6H/xMaPvKjogFRRQnm/eGTeIHczGcBKFJy91
	 lX7PhAkTbxDPPMuyk9w18Ei4AKJ1983B7DmI1VCRzJqCFMREkDAzzxZmlFlhxJ9Uva
	 x2Tupvqzl2rxTCHV7KTNQZY43oHWOv/C2XPR8u5YV6PUrvpHHStxlkJEHLDO/q34jD
	 DTTqASNcpaeag==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Carlo Caione <carlo@endlessm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Dan Carpenter <error27@gmail.com>,
	Joy Chakraborty <joychakr@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 8/9] nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
Date: Thu, 10 Dec 2026 13:46:28 +0000
Message-ID: <20261210134717.2443039-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_efuse_read() and meson_efuse_write() only check for negative
errors returned by meson_sm_call_read() and meson_sm_call_write(),
silently returning 0 even when the Secure Monitor transfers fewer bytes
than requested.  On a short read, the caller receives uninitialised or
stale buffer contents.

Because SM_EFUSE_READ and SM_EFUSE_WRITE report the number of bytes
transferred on success (the 0-return fallback in meson_sm_call_read()
exists only for commands such as SM_GET_CHIP_ID that do not return a
length), return -EIO whenever the returned byte count does not match
bytes.

Fixes: 7a0a6d0a7c80 ("nvmem: meson-efuse: Fix return value of nvmem callbacks")
Closes: https://sashiko.dev/#/bug/linux-71835fd0-5997-41b3-b243-5008941c13c2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Reject any Secure Monitor return count != bytes with -EIO and update
   the commit message to match
 drivers/nvmem/meson-efuse.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/meson-efuse.c b/drivers/nvmem/meson-efuse.c
index 029cad70a0af..c4e457c5ccc0 100644
--- a/drivers/nvmem/meson-efuse.c
+++ b/drivers/nvmem/meson-efuse.c
@@ -22,8 +22,12 @@ static int meson_efuse_read(void *context, unsigned int offset,
 
 	ret = meson_sm_call_read(fw, (u8 *)val, bytes, SM_EFUSE_READ, offset,
 				 bytes, 0, 0, 0);
+	if (ret < 0)
+		return ret;
+	if (ret != bytes)
+		return -EIO;
 
-	return ret < 0 ? ret : 0;
+	return 0;
 }
 
 static int meson_efuse_write(void *context, unsigned int offset,
@@ -34,8 +38,12 @@ static int meson_efuse_write(void *context, unsigned int offset,
 
 	ret = meson_sm_call_write(fw, (u8 *)val, bytes, SM_EFUSE_WRITE, offset,
 				  bytes, 0, 0, 0);
+	if (ret < 0)
+		return ret;
+	if (ret != bytes)
+		return -EIO;
 
-	return ret < 0 ? ret : 0;
+	return 0;
 }
 
 static const struct of_device_id meson_efuse_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


