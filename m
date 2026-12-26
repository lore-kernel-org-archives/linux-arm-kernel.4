Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842C6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 10:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BZObRX3d;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lhg3TbBG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=; b=BZObRX3d9ntGF5
	abuLFlDq+PIrTW2eR+jpivk/ssmzTpda8ivyFM1/vzXA3KGYeIJIEtcQAWJa/GdwX5OjFIzHeKi80
	6L8c1pxwlftIWU9i3qY+xIX8obcRwxcW9AGREVdtuz/R3a0KjE+kWm6ughFIlre/c0BzH5Jk8QaJK
	iBUeM1L6oziPheLna7SFTdO9IIC0gFBQwdz8LZEkYzrwEARl90jY5zVTO/oy+UuJvVqZQ2YDiWt2+
	VStKWPZvUzp+YhWld2gLGY+D8yfaodMh42lgq3wwCWipBGtoGYlwQB4O3zvH39sLeLOz80HYuW7h2
	7aB+3UHpkkX2hMskYqpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPO3-0000000HLId-1rVF;
	Sat, 26 Dec 2026 10:52:31 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNp-0000000HLA2-1wHr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 10:52:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
	b=Lhg3TbBGZVQfiMiRRTijgtT7ayEpPW6RAy8YJ06KwZa426vGEYCT3dHmLCLE4ehV2o4aiQ
	5PMfqR6WfyGD9CbCVf04kLqDBIBIS1lIIBAYKxs+gFmnaZqrHM0+4+YeiVr+rav33g8Vgn
	Vl2iB3tuPlGm9FSIff0yWofxqTxp3Ko=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-315-sfPmrEcSMn6QeOCkSdppYA-1; Sat, 26 Dec 2026 10:52:15 +0000
X-MC-Unique: sfPmrEcSMn6QeOCkSdppYA-1
X-Mimecast-MFC-AGG-ID: sfPmrEcSMn6QeOCkSdppYA_1798282334
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so42037835ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 02:52:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282334; x=1798887134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
        b=DKHxmHTJEAbZ4sct0WL6ci//Un+HsCXLcM5ny27nW5t6J3g1JF/FD/gpHOTVlndFIE
         9ny0oeClSG2Nnj1PrpytTYiMOywIevCuFO9/Pz3ubhdHrpev9h1rni2sBNpBBzY7Avoo
         WQ27EoR7qOgx4C1CyroyfP6ECyYdPbosnkXjXWu5E/GCbnCPMQDXX2QCFNUFaTTzQ5oi
         dzMGz8bjaUTR2lS7IrcXkxXd5oO9E7AcMhnEkeZVaKcp4Jxzhol+fxuijQ0T8Yz7j4Mj
         kqBHclNmc0VhoyRBrVmY0C9UvcE/4D34j+2nj3+695TtiielAZXRhhGOrOrMEMNxtZdY
         eMpA==
X-Gm-Message-State: AB4q+uFYfGFkf62gapFk03qz0UUdlwm/oygpK50Exz++g6NW8tGZvdtr
	+VLPHa7gbpqSFg13LUXShrWjYrxyM9R3LPfqbKhvm1BpOc1csE+Uy71UMUDxf3ThT/yfyRgI/jm
	XP7E4zL4TO0ZA3iZbvlcXbGyjuHYNZLgN2wixOsHT3s+E2u9zfF6obApJp8hzSKaZ5rkkFBlOnN
	Qs
X-Gm-Gg: AZFdTZdWkTVUqlvEs0pILKhK1qSVpsb7oKs6qmxSThSr2VN+lGLepwYIv8eSsPywahW
	nu8ivZvVDd63o0FUulD6yf5yKL4jBcWOpx9rSCx0Ii10mPEs4yMaq/WcXLUvgeQbxtQsQ3SDSFB
	R4r0ZHKBlVMvo6Ydpp6QiM2MlO8fsg+ltgpqYZmLkTArVJeOsohHGQLv/5a7xWedHYC+eZqfsQz
	uBpsx3RGrxovIkUAQJ28rTRjSGmcDiHKjxFnFnEZ9KUnb6pl/d6E899QFe5YceAGGm9/3t1LBww
	hjw/6Rmtlw0NgcoAEL0lqJAd9rqjkIygZdIgMG4YRVMADlIbcDauwHjGB4VXkiIlHkRJ8i/nVYC
	M5vlzzHpd12QHnGy19Ph+vuP78XRpWn+Bo/72Q1CUYJhnFaqPvIEU7SQMEvhIDnRSys6qpwlI9W
	OaaVe99Fkw
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470735ad.27.1798282333891;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470485ad.27.1798282333471;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Sat, 26 Dec 2026 16:21:40 +0530
Subject: [PATCH v5 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261226-zboot-loader-v5-2-7e98991a91d1@redhat.com>
References: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
In-Reply-To: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dZSuoP88Pb_BqAMBAbwHRBKHh1U2Atn3HsXkCdt6emM_1798282334
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_025217_698960_1F788C98 
X-CRM114-Status: GOOD (  11.60  )
X-Spam-Score: -2.8 (--)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the zboot loader to the arm64 kexec_file loader list, ahead of the
bare Image loader, so kexec_file_load() accepts and verifies a signed
zboot image.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/include/asm/kexec.h         | 3 +++
 arch/arm64/kernel/machine_kexec_file.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
index 0be042ec22c1..5290bff41944 100644
--- a/arch/arm64/include/asm/kexec.h
+++ b/arch/arm64/include/asm/kexec.h
@@ -122,6 +122,9 @@ struct kimage_arch {
 
 #ifdef CONFIG_KEXEC_FILE
 extern const struct kexec_file_ops kexec_image_ops;
+#ifdef CONFIG_KEXEC_ZBOOT
+extern const struct kexec_file_ops kexec_zboot_ops;
+#endif
 
 int arch_kimage_file_post_load_cleanup(struct kimage *image);
 #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..58a8a6e67dca 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -23,6 +23,9 @@
 #include <linux/vmalloc.h>
 
 const struct kexec_file_ops * const kexec_file_loaders[] = {
+#ifdef CONFIG_KEXEC_ZBOOT
+	&kexec_zboot_ops,
+#endif
 	&kexec_image_ops,
 	NULL
 };

-- 
Git-155)


