Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324AF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FCdwP6Kx;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bOAl71PU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qFJ+898lfpugdZyILk+rf+c/unInJwnPT7+r5cIIF4I=; b=FCdwP6KxFz/p+c3sr36D7BFTaz
	BtbRyveYg3RLZigQJ6bQwax1H+yFTK670rjYNidW+/q6dtRgy6bKdzn5+jniwAyVG6U1zRNDszhQF
	lTCnKyzWqEFDvbmcNRx2UwwsHcz0ksDZW+52xCA64dSYYzOMvWdAr8+XzyRWUORP12CEtTtmk7TOk
	0grggg8F9G0XOsIaXs7Uv3dh1Ap7KvBU8dVOXwTDYYbIdFgDUqNod4swy0SSGW1TMJX4QHJzP+UJg
	Cccg7dikx14igED3sBNidLSjO9GSV24w2mRqI9pl78+bygxAObZ8YMoa78wvycIQo39LHWIO7Ovfl
	eKfPywZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqfa-0000000Ch5i-13m2;
	Wed, 02 Dec 2026 20:11:14 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqfW-0000000Ch4p-0SYC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 20:11:12 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so2664397a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 12:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796242269; x=1796847069; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qFJ+898lfpugdZyILk+rf+c/unInJwnPT7+r5cIIF4I=;
        b=bOAl71PUEeZyjXK7d0goiKswKq1sDXfpEEcGC/g6vFa6K4kO8Q8YNF09hK5+XZvsVx
         0OyWkLiPQwQ2pP+ZabvMAKRwUearjFDn9mpt0L1j1fmRGJ5sGuxuusrHoLSOg+E3v54M
         LCeW9p0WAh43yKoD161O1tFPw1YEagzhqyxQtyhRS1u+ABy+ZKQbtlSUJreBeDByeZXh
         CvMYQEzj4CRojZ+6wLdBQxVITedVfnewIOlia4We23p9xDkX+6NmFU5p9C4YjFp17fbS
         HyzRKGYUYl9KTq3xQgDfT8+rXwhxZIIJ5YbO8HBHWL4qBtx9QB+7Q/kLaL/fz2uM093x
         O6cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242269; x=1796847069;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qFJ+898lfpugdZyILk+rf+c/unInJwnPT7+r5cIIF4I=;
        b=tyQCbWYVXQ7C+VWvgL3gs+1gujYi0lnFTPwX4OcQBh4qQWLhf2FAx2SjEuTiUCigA1
         1YL2i+m3GSse7Tz8/HxJRqlq4G/lttfHh3TQ+5b265reKCQYuPq5Xj7Cti3kY+rXt1QE
         DyKSg0HiBL4g7Pl0LYKJhttQqACxbNZDgS5YFQuC4N31ML+492jZhW+oyTLCJKE/ASoT
         wbF/C7xvhyo1zd26+Nxn1rGYiz5diOQbMoZ3hvnQsISNVly4ztL+K2Sfvcuq5XkjaICF
         p5Iw7TPt0QXrSEAYykLfMCfOdCz7S08CnLowHCFoBh3phhLDWpIjAUy3uAvjMPQqlLWm
         ANVg==
X-Gm-Message-State: APuU4Z8qXJqsvui58/DMfBP85eK+Vm5SXykJHdedB2nxUsXxRrRbwZYf
	NEsVZ3A5RUJGGzFIBk0oCFkRQuvCTpNlRTynEce4NlLbDxMtk+op6Kzupb43AxMHnp8f5k/XsbH
	CxSmT
X-Gm-Gg: AZFdTZf9xVIxBXJaVyZZ4m9lnuAWfCw272xCIqBYoHs6VRiiPJJd8pEfFXPSBslvp5E
	EHXC/hEZpLoPVk00CduhYJ+imyMaPc4BzSPXuWCab7nUddAGunFRntiux76T0XS86khCTkPncBs
	IVPnCwaBA4Utr7dPV3FE/pesIV0dV6UOIpD/8CnsVvViI3kv72iZMe1IsKRs7zWgCcAjURP+EXN
	OJ+lB0x7wVH6fq6e/FVC/fHMSCr0S0fkrra72Crb0BXcjeoiU2BDGjm89Lihpt5VJ39Kl/i8hgG
	UMgM71yLhUM5fWuobaDO1doF4+ZLx4i43WBJ6y8p+v7fIERTEeuzW09mfWR4rl/Kgw1Xu75SHPb
	yKjcbCYcCWf3npUvOfgD9Z5GO+TKxaWiVsz3JmbvEPJljFV5/ZbhvYILKBvtHxHKLKREvq+GJbC
	/hcMboHv37H8CCMku75EhgE1btq0dwOWymTvT1zylCVIYguo4Ol8xvSQR0H8WBt2UjDC1MJcG4Q
	TXpAc8Ak41aBABHQd0/bGUEA3BJRZbT0QJdP9Sq8uArPHcPABQ3UcB5qC9G/TZFF7vm7BsCuVmb
	tGA5jaqHKvI/uPNj0Te3U8ZlBQ==
X-Received: by 2002:a17:90b:4c12:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b41c95408emr40171118a91.42.1796242269050;
        Wed, 02 Dec 2026 12:11:09 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784e6d1sm657856a91.5.2026.12.02.12.11.07
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:11:08 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
Date: Wed, 02 Dec 2026 12:10:58 -0800
Subject: [PATCH] arm64: dts: mediatek: mt8183-pumpkin: reserve OP-TEE and
 BL31 memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-pumpkin-reserved-memory-v1-1-6cee8ffe5e17@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAFF7EGsC/yWMwQrCQAwFf6XkbMDtwYq/Ih7i9lWj7HbJ2lIp/
 XejXgbmMLNShSkqnZqVDLNWHbNL2DUU75JvYO3dqd23h+DgMqXy1MwGL2f0nJBGe7PEQUTQHbs
 QyetiGHT5nc+Xv9fp+kB8fXe0bR+5QYF0ewAAAA==
X-Change-ID: 20261202-pumpkin-reserved-memory-acfaaae7871c
To: linux-arm-kernel@lists.infradead.org
Cc: 
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1935; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=0QTicewaDTEPkouOAKUjB/tNpcSZPdEBVM+gvXWEcTQ=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrEHtbHjs+mSZ524p0nwnuWio0F6KEShdATG4/x
 UzJfXZT7S6JAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCaxB7WwAKCRBZNxia0/vG
 ZVB5D/9BBhNeo/C/XqaU09saemhyHoB20+n05nBIpogrk4R8OhMAYcmnu3TklML0ycM4O4pzv0g
 6mnnE9fX37YCTWWoUcgwwr2BBXSxSIVIfT1/paSIxqcvdE9dtjcKcJxJgavT2BtLkIL9qrAQU+5
 +DGWKqt+qvymp7W9+doPUa7jVy3VuEqCNh+XtCqHoH+/WtmTWpOiSeCd1m/JtYypeJ1P7d3+nsA
 bpzYMEHNBVwRmPVnPda0ToUhtYWY4lMOp5OSvDKjApeJXzRiVV2+ofSdvyJYV2W2x4QkoH4yAeK
 C3O97Qxh8qHg7VMX3Z6S8UKVD3QZ5Xs7YKWwH0fP1TB0xetq9aPl4IyPsZ8zke1unJ15ovHKCx0
 mDMy6vs2N5Pyn50HbWpmcXKGi+t5GM7UQiTKFwvgQw1ua/GPjNXydBBsJgCuFsvh6MifK+nZtc2
 GyuIhdJj9S4t3JEX1LMQz9q8VgIs1emxaSitBVbX8HvYUTUcgXVDR4K9e9c1OIqACFSoZXBKNOs
 u8SYhqK4fK8lK5g7vvEuH5wYUulImTx4DtOxCI/IcLGibqWYBPcmgwWB2thpqXDwTxEo3Ku+gTu
 cajHzmjgwlefQpVKGtottFeGRj1AyrYoxh4bTxiOoXx6kM9eKF2/yNYfPccswxjEmGDWfc0B9wx
 jg3RaXUn36Fui+w==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_121110_162369_2BE70522 
X-CRM114-Status: GOOD (  10.74  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Pumpkin's firmware runs BL31 at 0x54600000 and OP-TEE at
0x43200000, but only the SCP memory is reserved in the board's DT, and
its U-Boot doesn't add reservations for them either.  Linux then uses
that secure memory as normal RAM.

With a small initramfs this goes unnoticed, but as soon as enough pages
are in use, e.g. with a 37 MiB initramfs holding the defconfig modules,
the board hangs silently while the initramfs is unpacked, or resets
once udev starts loading modules.

Reserve both regions as the vendor (IoT Yocto) DT does: 12 MiB for
OP-TEE at 0x43200000 and 192 KiB for BL31 at 0x54600000.  With this,
defconfig + all modules boots to userspace, both with separate images
and with a FIT.

Fixes: 19b6403f1e2a ("arm64: dts: mt8183: add mt8183 pumpkin board")
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
 arch/arm64/boot/dts/mediatek/mt8183-pumpkin.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt8183-pumpkin.dts b/arch/arm64/boot/dts/mediatek/mt8183-pumpkin.dts
index e47955602c83..70bd04420dab 100644
--- a/arch/arm64/boot/dts/mediatek/mt8183-pumpkin.dts
+++ b/arch/arm64/boot/dts/mediatek/mt8183-pumpkin.dts
@@ -33,11 +33,23 @@ reserved-memory {
 		#size-cells = <2>;
 		ranges;
 
+		/* 12 MiB reserved for OP-TEE (BL32) */
+		optee_reserved: optee@43200000 {
+			reg = <0 0x43200000 0 0xc00000>;
+			no-map;
+		};
+
 		scp_mem_reserved: scp-mem@50000000 {
 			compatible = "shared-dma-pool";
 			reg = <0 0x50000000 0 0x2900000>;
 			no-map;
 		};
+
+		/* 192 KiB reserved for ARM Trusted Firmware (BL31) */
+		bl31_secmon_reserved: secmon@54600000 {
+			reg = <0 0x54600000 0 0x30000>;
+			no-map;
+		};
 	};
 
 	leds {

---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261202-pumpkin-reserved-memory-acfaaae7871c

Best regards,
--  
Kevin Hilman <khilman@baylibre.com>


