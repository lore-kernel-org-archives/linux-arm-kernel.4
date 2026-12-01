Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C0A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NnSjsQ1r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zm5yyC3+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tL2+5Gl5KHsYA7qmZRu1S6sEvI/t6tEmoVKsptZLft8=; b=NnSjsQ1r3kCaJ3
	0LFEJrhSPdIM1RrjuKpabEfIC4of+j+fhhWddusr9ANmpLraFTv1j7YTnp46hRM70G4mg6pdFDseC
	Xaa/P08enjAW1fc8EpfHlRYyWGBoZ5JpDYYtp4xn3QrqvrJtsM33m3H4ZUx1IxaDvO7QUnc+RUCNz
	XyaYb7IMI+gZzFGd4p23Z4OJf96b6dd07M9Eaiapoz82PYsUaGMCLQjHAxkr4W+8hG4zRoN/Z2UWY
	3kkCMjKCqVQSSt3hoDRi0BfnHu50qd/QdfSicGvDlsxYHtkrOP1cdwlvnODuxL8WdCTnkhSV/p02s
	dH9+o5shSEgl77P5iSig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD5j-00000006GJj-0QDi;
	Tue, 01 Dec 2026 01:55:35 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD44-00000006E4V-0yKS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:54:02 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso102937745e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090030; x=1796694830; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tL2+5Gl5KHsYA7qmZRu1S6sEvI/t6tEmoVKsptZLft8=;
        b=zm5yyC3+cHqEPIMNcT93WE4WB+piv0TTA3+exHFlMNMoQgTpOtRSOw+NZbNrQxxX5I
         HPw8btFw9wO6BtCAh5EI1rPPa3rgykUs6JrgnNkDQymLrcK+t2fBlHPoEQb9i8E1r34b
         3nK2b3+RFaelgGzOtR5Tj5NdHFJaboBQt+82+ysWGORRqpM7wuZwCcYfsoj529m/COAB
         ZHJxmj9YvCCVV5752lqH9kvhD5P4OAwhmOAfYMyqT0wkWe4IPDnSy0Vl+95q219lXBsH
         Xmwr3vb5ekoSAwgChIqDXixOXvowN5XVwKZXzIHcjTS/HBTioOQ/0FThg3vVlhRbE2RJ
         L7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090030; x=1796694830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tL2+5Gl5KHsYA7qmZRu1S6sEvI/t6tEmoVKsptZLft8=;
        b=js8tEZaGAWDelNfJGHsS42iQYuxYapPVno23nb3D+zsrt5ws51zFLi7BYA0YUIuKzy
         UFukaN5RxFnIQNn2B1yRp3StHdVg71VJUr5PhbZTZuPkXkn6oIuKgxdYpUhEUnqhXzGY
         mSu73Q6z4ovBisq3kW4Ebgk87vg5c3JDxjz7kS8rfk6bYgf6a8BnRPrJ7lZSgrtwMqU8
         qkOF4qTetEEzEW1PZ4zns16RkNBx3wkL5guu1Cmj66bmAiULqop6qOSJ8iAUM0ysBoMd
         N2K26yBl6pPMxxT06Oz3JhxFcHeuZcC8sHaykONYDnjHvaauumrflWSCwUGOkAmlejSF
         X2kw==
X-Gm-Message-State: APuU4Z/rDcCOWxAMaRNLViGYGVQNoKiT06tDwOKBBsfs5pGCuVU7c2NZ
	Vd8Xw8vcLzgVRwEJ+VLia2rFWx54mCkIkO/r7fUCWOJxZxwWbcXUpih2NvJG7BLhbL2/qxm5
X-Gm-Gg: AZFdTZfbmDc5GhI4mZGyce/5dBMmw2WkBDzMuP+CJIn0v4qSqccVHre4pBjxw//e1zA
	PS/LDQeZKWyEMvEC0Gou2n40FBU9UiAZiaQB7kSfofLwX1qo2wx6d/pTV9SkQJ2Oqdyl6AWb1VV
	2cqXmOuJyUf44ta6BfdypuwzWbbCmTJirICVeoWfYlcSD39gpAyVW6KhBuq+1Y/CuToj0N5qWzR
	ZLqYGY6+qNkfY6HG5So1yjT5GnHp5OxME2wChUsSVNsvJdMS/m5D0AmTec50yHGo+jmPiJYM1s9
	ufrlE4pbKPf36Q8S7mIW0SoXEGzwmyGG/+dSAur0s5oHb0O9uCDMFYfUWp7ILeVAFS40ngmIQQx
	dRuoHxDTasjVUXI+8FQcvJbg7EVhsbFvu5D75dETIAUKHtdw96IIt5PBambSFMKwIdT9jPAL/Z4
	Sifr4Ld+M4FCDB2GZKDT+h3Am8irjamFIcynQbABKpmdtAfHutjZE4LZSA0v0ijrPrJ/sGTAZst
	EU4OhLtydujfY7+B5OdH2/p4QrZl9AS88k1ZUxVhf8tt6I4PAbjTE7VVM74YBxSG9VwIsDwWrlx
	t/66CSyQLxYs7PXrAVzz3WfFfu0fZrYeQKZgmQ==
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr806111625e9.31.1796090030499;
        Mon, 30 Nov 2026 17:53:50 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: [RFC PATCH v2 39/43] crash: Size the vmcoreinfo page array for the smallest page size
Date: Tue,  1 Dec 2026 01:52:11 +0000
Message-ID: <20261201015240.1017259-40-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175352_292296_1D3002B6 
X-CRM114-Status: GOOD (  13.69  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

kimage_crash_copy_vmcoreinfo() keeps the vmcoreinfo pages in an on-stack
array whose length is computed from VMCOREINFO_BYTES and PAGE_SIZE, both
of which are runtime values with arm64 boot-time page size selection.

Add VMCOREINFO_BYTES_MAX, defined as PAGE_SIZE_MAX, and size the array
as DIV_ROUND_UP(VMCOREINFO_BYTES_MAX, PAGE_SIZE_MIN), which is the
largest number of pages the buffer can span.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 08a51916386a159aeb15a6e51605740a895b7bb5)
---
 include/linux/vmcore_info.h | 1 +
 kernel/crash_core.c         | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/vmcore_info.h b/include/linux/vmcore_info.h
index e71518caacdf..f5d49e71ac7b 100644
--- a/include/linux/vmcore_info.h
+++ b/include/linux/vmcore_info.h
@@ -21,6 +21,7 @@
 				     CRASH_CORE_NOTE_DESC_BYTES)
 
 #define VMCOREINFO_BYTES	   PAGE_SIZE
+#define VMCOREINFO_BYTES_MAX	   PAGE_SIZE_MAX
 #define VMCOREINFO_NOTE_NAME	   "VMCOREINFO"
 #define VMCOREINFO_NOTE_NAME_BYTES ALIGN(sizeof(VMCOREINFO_NOTE_NAME), 4)
 #define VMCOREINFO_NOTE_SIZE	   ((CRASH_CORE_NOTE_HEAD_BYTES * 2) +	\
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index c7eb72748fee..ca7252fda848 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -43,7 +43,7 @@ note_buf_t __percpu *crash_notes;
 int kimage_crash_copy_vmcoreinfo(struct kimage *image)
 {
 	struct page *vmcoreinfo_base;
-	struct page *vmcoreinfo_pages[DIV_ROUND_UP(VMCOREINFO_BYTES, PAGE_SIZE)];
+	struct page *vmcoreinfo_pages[DIV_ROUND_UP(VMCOREINFO_BYTES_MAX, PAGE_SIZE_MIN)];
 	unsigned int order, nr_pages;
 	int i;
 	void *safecopy;

