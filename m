Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9098C606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m9O8c3XK;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KIIql0wR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=; b=m9O8c3XKnAGK8R
	RxjjMinarkNjpD8RyLlzc2dqS/Bht3TLYgT+qpSfKtX6/01nbvVxGL3xMMuQDc/8IjBc8rRZu+Qhx
	QYEjfZ5OlAzSyg249TsZyCG9UPcNZCqT0qzxNvsehvM9k1+JATamDPbo7XwHb6FGfAjHa56AwlPk6
	8ngkMIiSe1nyg2UtAA63eQv0J/hMaX521WhQgyaA1VP18xspdXs1UeE+Fz8CPYsS/TPI1bgBngtyo
	UCS8ele7+hXgmrkF0LfFPAi9X7zcuypF7D9EccuQvjGO90EQmAaAqAqEnCZRkcBq6u+RBvOoW6WZh
	5ZNWqMKzdqMWd6lLOpbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1h-0000000Gnxp-2zou;
	Thu, 17 Dec 2026 12:56:05 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1a-0000000Gnrl-1Wt5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:55:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512157;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=KIIql0wREoABHbPVrFMDbecfOXB2XmDVNyXRZ3AQfiJEtTSfPLMtUYwd898JHMR+c8c4JY
	nBG33QlbBcLUcBNHTnpg+JT9hR7JQlY2lHm4LPonRKlGFq8CZXOSpHCYClKLwOc7QzRH8T
	evMdR6+hvyibFpbA7Kw5l0c2EPwUV78=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-tDBmK6RSNMC7RcfD8Jy1-w-1; Thu, 17 Dec 2026 12:55:52 +0000
X-MC-Unique: tDBmK6RSNMC7RcfD8Jy1-w-1
X-Mimecast-MFC-AGG-ID: tDBmK6RSNMC7RcfD8Jy1-w_1797512151
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e93df2e267so397561b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:55:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512151; x=1798116951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=TeIfg2jkKYC6VFfDzA/OvYIM7p9v+myMgks6SGEscnlIKARxaBdKLMeVFm/cTZ0FmD
         0xwaP8exxwVM85ZOjYtPbZ8sGLm+jFuKJ8QMr/J78IZgD5lMDmL8KxZCRWbZGkx8c9fk
         jtBGI7jXrDNC5bfsGA8anPnCqHb61hSG1CFgdPrl57Z9c+QWEXYyPcSk+fev7SVnLUiR
         lCaSfulCErQCKb/3/dWC57J5BhpGmArI1qYhJAsU4cae2d4eQoHPrIsrEPIbdfMJAdWB
         zh47skk3j3E5ViM+40eWaxMtqWWS/NV8c5WC4D9dJ0jiGLY/6FagxoA9FBe0Orq4uaxG
         7KDg==
X-Gm-Message-State: AB4q+uEtkJF/yNlBzpIXVYH7HVXZSziS4ymDB9rwDUIJigdIXso+hPu4
	ob1SMdEOKIJR7RsKH0XyYsg3RkbHhECzDvNEsdtbV62ig1tXcC83Y9nnk9diyUH3M+2hPwnxXvW
	GJ+cLzmfjW5pefqfqVE2BDxcsDkjaWsWmTbbkRbckiqKxsA2oeSEJWbsxpYjfnZC0Vy7hOrQICa
	LH
X-Gm-Gg: AZFdTZf43iy04HTMU2o56LTzdatuj48NLcZPxlSmVYVvaEUaKR9G0JaJYw8N43QKT4a
	XWLMj0TvN2gpDXQ+TPtxMHVr9CzhTVydvC46OSzo86txMjv7bIV+UE/mr32T30KEcqr5drczoRZ
	DiNp5n2fQbMXVNKEQ4e+GQ7KBqsVTleYcd+8CCcAAWT2f6unErkrzqWFiPocOudS5V3sWMGOCzN
	QFu9IC5bREIt/R7wXxa5otKLNJcUIURw5gWhKnpKn4ttzOfH0GRNZNk2a2buLmZVP/9sy28If4E
	qGTn7Gb+fEpQLHuifu2+SZdIGBsIilOcqWXcUp9V1i7sVOSbvibioQmdYxWWZVi3wjLYU0KWO4z
	J1iwFyqAipmBsqNYbQPBveyXiFjvi3hiEQBV4eJYdtw3LN2oQKC2i3jGtu3zLV1RRUKkClLZrwn
	E=
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330180b3a.38.1797512150817;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330154b3a.38.1797512150377;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:49 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 17 Dec 2026 18:25:23 +0530
Subject: [PATCH v3 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zboot-loader-v3-2-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
In-Reply-To: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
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
X-Mimecast-MFC-PROC-ID: n_Q7ihdj_FMo5yQAVLKLVtxlRhh5kDeyuw51tz-KA88_1797512151
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045558_525054_5D13A225 
X-CRM114-Status: GOOD (  11.46  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


