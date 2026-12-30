Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F29606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBgI+l2S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOJHQLX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=; b=iBgI+l2SnWNQ1kXFp+ntVJPbSe
	viNnF1GtQ879vCOQliVv56OP5ES0hr+JNsZo7GfZInAGiZDOGbowwx2zgrZs2T57N5rfNHHVVGlB4
	VjBM5Qf99NSC4ZaSYso0q68CaayDQvrDR6j8jjn85HbFdlfiSVrB1zvLaPO3l50EsxfA3PwmBHCkZ
	mcuHA2rC8Rh6StNkD3UaWWW26iJYI3DHqVzK1AO3F3++H9ffHnivMkkYqHcK5YjrC0iil7bCYrus0
	yzCel6a1Bc+1yfh3ziJBWdAa+xf1AfNRnBdFt9/n6MBaL5X1m3QKMzgyg5gHK/m9/HH9R+gEWG38M
	VnXCWUtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDX-00000005TQb-1gSa;
	Wed, 30 Dec 2026 10:47:39 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCZ-00000005SgC-02Dl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:42 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38ab8092b33so10810925eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627598; x=1799232398; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=QOJHQLX90huGkJ+9Z0djQBSgDLbSzmVtuxxk1snmyiqt+jBAD4FF291EQaLuDSwiN3
         uDzWt+FSztp1G6BdkEYjbpHexi7zvfQJggSQU+VsbmZcdeiIo38pxI3SLODfyVRgyCqa
         G67PebTFoOvcBDiDhnPaxIO0GV3pIVIESq/vgf/BydsYGJr6mx5+GI86o9clNP8zwl5q
         rUd1W5fMH5gbrJDM+N+jQT+xa51k5FrBTuOxWRP7vbHhu0E035dZNCIcfCRbTXzRlWzk
         sgungNjYvPBja+3Ogp0OVu17a/Sglf9FGH/uHsvNQWvINHDlurtgqovO4G/D/n++3nl+
         llZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627598; x=1799232398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=c2GJjVQA6PglKlcbAUaYN1pyutXlm8NwQiwMK6KdrYCSF0s37mUAWDtsPp8AiDuKpM
         B4swhdReVRYwFh9YagF9fbyjoLxQzTKfDwq9LLYSi+NVi0nG2y2NPqYRVZPKFCOEcgt/
         JwIK074kIxnTEQWT8bIOWRkT9ADe6VTeUx5pPi3bN7424PtB3LnFtjJJopsdEle7sYZn
         k3CRsljub+ZlkMDx35c1rfOeGUQAaaMtylep3Topd6tvQOhzQVtZR0wThROPW4ic7m5f
         FKDVSmm57e/nqbGFji8Smx1ztHELu8bhYeI2mK/ryptGSvongxrvWgU1JbSL8X9UGjG3
         gFGA==
X-Forwarded-Encrypted: i=1; AL+hErGuLn0ZFfnkn3mOkLT6tE34shDu/7AP2Xw/0NH/h+vG9FeMre4saGjveOv7ScA7KF/G87PaGpbIx3nbzqf+2wuO@lists.infradead.org
X-Gm-Message-State: AB4q+uHQDo6pI5Zabg2BA6G3JiJxnRGiS/IpS8N9EZ36e24psSk80iog
	KDI9aHoutz7ljkbWmxay3luLbDwAaegOpiIe8sYH+oCgi6HWrJ/grcq5
X-Gm-Gg: AZFdTZduwaCBnX/Ps0n28TFpIHL+JFRAqa5mCaDJy8cdSEVgIu1XlezMKnDoixeyiaz
	k1+uTTzemYqw40zRsL8oD1quW3ai50DrfSU9nNB0Njj51qkm89eS/yC5FW9LZYTS/r00ZN2pss/
	R3ggGtSsPkptRZeldik2qeHWjhHph/WYV7gTruXz9/lG1EwIhd9/KOqtFb81DhE00cscNrLUnCI
	Mjx9GjSF5QLjddn2MhLXYptYr9ha1vPy62Ar+JKqZ9dzDLBZKLK+zCr2ZCjIgk6yWrzpEF9rYns
	BSMVxqvW9SBJKsxh/uPV1d/7qWCxNk8iinErkCbuoltaNXJDeTb2SLF/VNnRKJ0i7TJ49NT7yPI
	EaCJpLsBEQnCflW3gQhWJ+7CNFZebHHmc31qxrzYPhEHgnJ1Z4v6OH7hJCJn6BEoGnrERkfIGDi
	7ZXb8VZWyAnBGPtmfGFZtJRqJPEz+D9sAu6MECSVFfSWwhgLuR+7zQ/TdHcZxl/53m+52Iv643M
	6YhyzMfuwzOrR7i+sb7uak+dmkP1X0/F9yzgi6uonNKvneoL0FSKWZHpK4rMlC41r7+OGwzyEFn
	DElwjZkCVkIcZtvSRkl+5Fz2qO0CzzF/yWURJyC56G8259y7AyFc7ljZMVIveMlg6voWDhetZxv
	pgtEk66oV3/bj8yDY
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr36392198eec.22.1798627597861;
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rkvdec: vdpu383: Fix two cases of wrong H.264 output
Date: Wed, 30 Dec 2026 16:16:29 +0530
Message-ID: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024639_619348_A0F211E7 
X-CRM114-Status: UNSURE (   9.24  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for H.264 on the RK3576. Streams with a PPS id above 0 and
streams with 8x8 scaling lists come out wrong since the VDPU383 got
H.264 support.

Results on a PamirAI Lapis One, compared with software decoding:

                      none    1/2     2/2     both
PPS id 1              wrong   right   wrong   right
8x8 scaling lists     wrong   wrong   right   right
MPS_MW_A (JVT-AVC_V1) wrong   right   wrong   right

Tested on v7.4 with other decoder patches on top. Without those, all
H.264 is wrong on this board, also on next-20261221. That is a separate
problem.

I can send the first two clips if they help.

Utsav Balar (2):
  media: rkvdec: vdpu383: Write the H.264 parameters where they are read
  media: rkvdec: vdpu383: Reorder the 8x8 scaling lists of H.264

 .../rockchip/rkvdec/rkvdec-vdpu383-h264.c     | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0


