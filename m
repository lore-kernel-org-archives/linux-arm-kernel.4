Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C90F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T0XYcOJD;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e42/t1Eb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=; b=T0XYcOJDKQdknv
	Bs+s20w656udwsozvn8HsZmJC4y0GQHdDC3jfwrBrM1R+IhroyzCjLbAhYcEb+gKfKlSStzo96VN4
	k0tfGfDeWFUqha5Cw9eWI9KZARFzzSE4UxPmBRQFXu0o6MiyN5cBpwpJYOU7QswrityW6gN97pV6M
	uQ0vXcPEDinKrgIFhw++7OycXldsz50R0o4QfcrDyFgAyJYevTa0PEykP0QcnpQACJyuUP7+mVy7f
	AlfiJtsR1su4Tf5jKGBjXzE0zSs+kuYV+5ya74Z4l/H46aTmMX+/HP23WP0RkJEbwHgdetT+FlPnb
	1+LRgsBWco64RYLUKA4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdl6-0000000F8dW-0rRS;
	Thu, 10 Dec 2026 13:00:28 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdkz-0000000F8YA-3Ocf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:00:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=e42/t1EbpHjfkwJ2TSBxm4pKyCOI7PiuPRsicdXaMRPJkFyxmIV9LdtyS5t9kXDp1kp3lG
	rLH7r5LISXJNkUtCpvRD1Nk0Bn62MF9X14G87mejCxZOmBKTERLPbzkBVAcptUiBF3BdrK
	82VqtTpgoHgkyXnyHG4fXYx+9yX0YMs=
X-MC-Rep: binary re single
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-244-YLludZNSNySW23bv_k1O1g-1; Thu, 10 Dec 2026 13:00:19 +0000
X-MC-Unique: YLludZNSNySW23bv_k1O1g-1
X-Mimecast-MFC-AGG-ID: YLludZNSNySW23bv_k1O1g_1796907618
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1411068bbso461405a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:00:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907618; x=1797512418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=miRUlRoI8aGh7DOSfG4WfcjorPrhUMG0bQRca/gU0PfbRx0GYDQoFCLReb9ZALWtYG
         6brDI3vjQqEGiOg6KqNhX/L5PHUW88q6QLU58S/ZP86ruLP6o2oN2KdJLyjusyiBv+bC
         NWTgQqYH7+DSUBM/qeiwwHwprcDL1mN1LfVSgopcgbxm+3QET0ss7qg0+LfrFkw4WOZT
         E4e/HOIsXNKq1fu7A6Sj337xTyOyyLb0oXhnr9GHsQ/h0h1RjwrmkKTrtHUG8Voc2AiZ
         1oFIJ3IgH7Q6e33cZ+gc2CjFflOIu9+OmT9mGzu06fiaf66RBXuf0oGs/CSvddzjnKas
         PSqg==
X-Gm-Message-State: AB4q+uHvav7YdL4hhcwbXDvAjV+fvJj7s3GUq9wusfMwaRjdaZbuB08P
	+R6qWg0HHwYqrR4Dl3JAuddU7VQOQmmoNLNugKwMHlK7f4mBkKtyoZ31jCz4erNuTmyxg7pm/m1
	0VhHqyQW/k2Req/Q6WEh0/hgeP9he/Bmzc+ABTLkozHXzk5NfDy7vDRX27YwfCBgALxiqJH1ZcI
	MM
X-Gm-Gg: AZFdTZfZaWSVifUl/vdr4ftnmGe0GRLAHZisNjelEiJE6JbLGYUfEkVQ+aFC4ZXY2zN
	odoN9z/AhzdUhJkGS5g2a1oYI68rvTcoDvMQ3B8viGhdhr7HS+fUObvQ9prRG0FoOldeQePeVr8
	6ceVwvnpPraFKYuhpGOyOctSQRautqappiqLruabREg+5TD/o2O4DxgHgCAJ/x6eQ5W+ChF4Qd2
	k9akv8THleoXtPy2aGjoBNZMMSJB3KDA1nVLs3YGu4ihnXmmcDTc9s7Estrx/iGqn33ZzpOX+6x
	qOPwnoHyIGF6MsWNnLNmaGMgEAuxS8mQK26srKgy4F1lSEZs8szFAJQpqRCe2HkVfUPFqd4DQoV
	NIifjSNN8EYXqDSNxxQ1V/HubF0BBiqtIURsQLD+Pccb/HvTALk06OgL/PKnSEPbDX6SiWBkT/g
	==
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65440425ad.61.1796907617661;
        Thu, 10 Dec 2026 05:00:17 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65439895ad.61.1796907616932;
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.05.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 10 Dec 2026 18:29:45 +0530
Subject: [PATCH v2 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-zboot-loader-v2-2-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
In-Reply-To: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BP-HdAx7XZMStjMzFaWr9dk3A-DfcDcsa1OaN07Hn5o_1796907618
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050021_927591_3660E808 
X-CRM114-Status: GOOD (  12.06  )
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


