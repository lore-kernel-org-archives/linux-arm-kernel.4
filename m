Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCA0606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bVN7GXg2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAcl/V40
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zPn54BCa2jwTD3tu2GE9CULkVJHaQk4aA8GvWGgBwNA=; b=bVN7GXg2vJ1Kty
	lqB4Bhi3GXQqLDX8u70ZpNSbf0/oBUqTZE8RiVGd3PpjFDKbTYtBb5vuMplxUxw56U5EI9mQiiGlg
	zQ6Z790E91SmyB2HdyGA3PfhfGR64C2qfdEmOtId79EDiAw+0NpsCqLpc8rgMLQep5xljtAjZrwya
	lAHuGTjhrWKGRUE+a635Resbt4k38DGjwguUpW7PGg6A3amrYdbiu91+wd1g3+gbhdvRKpeUrcTp0
	bjwRb+15SRbXDAoEjpr5JmJm0HUpsksvyEwvnGgAyFs6udyPyiFDb2C0QSjT/NOwYtKpSVGmvZWte
	bJAGzSmaR/AC42uoBBRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWV-00000005zQn-0mUY;
	Mon, 14 Dec 2026 02:10:43 +0000
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWF-00000005zHr-0NYm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:28 +0000
Received: by mail-oi1-x235.google.com with SMTP id 5614622812f47-57ed36fe639so1430840b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214226; x=1797819026; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPn54BCa2jwTD3tu2GE9CULkVJHaQk4aA8GvWGgBwNA=;
        b=BAcl/V405KD0yrqWRgAUGkC7SxcKCpb2IrMqexkDPdK2zBjHyB5vhqqai/AJ2UZU2B
         RFjNAdwM60SyxoNwBNAk2xabrkxpV9kaq10yAGgbmhe3vxz8/imRl9cIm+BfKG+dObbg
         XKf046fhhOvqe4mcqAcDsSRBCSD74dZJhI7rXi27C/SDrRBfhrgUSf/cI+UfMpdilkZZ
         J5/sxI8xCF9dFlensh51e2lyp9UZpBu1tpr3BzO12fhB+3FVpWJoVgiPtmeXKBqJsNEw
         X0azLrD5WAN8upSnrJKIM8UC3sIv0MGEy2Q39pFah5J+X60JZ4LV6qha7wFuoDbzWHDy
         yq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214226; x=1797819026;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPn54BCa2jwTD3tu2GE9CULkVJHaQk4aA8GvWGgBwNA=;
        b=V7TZ3+FqHgSmq/hhLwZXwLyUbu5uPFK89ewjfbNJHVi072nY8ELxCsEfIXfzj0Pk+D
         kPAe9WmWPnzIOSFD31VUYE5lei7I5UaSM5bA0ZO3PPHy43RNntWZr2Yxh/WloX3G/awM
         wuD8IVyeXh2N5Oc+aU+/m+s314xlmcfQs1a1BSL5SnJOeddS2csAAjr0/tguFJGuA1yP
         ZAh9htnaW/e1eO3+RI8VX0jBHRkVskP3gxyFuUrQ3bGyvySEdmftv/PJmtEl739J4srD
         JLmaqZ5g1efFMCLciWyJYXmUqwruvV84sHBj3rTMc/MYcxJjFg0ONu8VWXA0jsfpqkBD
         71kA==
X-Forwarded-Encrypted: i=1; AL+hErE889OfHqdSvh7qJUQEOLKbANDGUYllnQcU77o+Jybt3TLc1VsgP1ofOjg78jqWIqvnKFkTDqGrh3BYaM0X8xnn@lists.infradead.org
X-Gm-Message-State: APuU4Z9NpTqJmbD5q/g/uJpC6eAk3C1c0rdhYKgoG30vOopagUyN2zoB
	aiQF6+hyX5c8mrFpwqgOXGXsUqCls9oZb1WFMTq/IAKXcRulK3NcM16U
X-Gm-Gg: AZFdTZcQGMe12UxrnYBzZV/9huDgt3Sgr7Qipvobcablz5eVNFI1k4mSIXR+RMzt3o8
	G5kdbaS/bikZ6QHG7SRjsKFl25fb9A0qnynJ6uM4TVpQ+2+T6z7/QyemdvW1lF9BSY/D7tejCZ1
	9nLYcUHQ80p2lSdvWk/pQHCAghR68TBNRSETwreBVaitydDkaXlJSr1ooWM32LDxLUQ9oD9ux+R
	WHc4cL/RA5Zmkmq0xqWTjSw9huEQLKB1s/jfFuM6DVj/31PbCrDAggK38ZXSKRr/Mp757uzme2i
	HNRekZD5cBfbuh6cNMgnPwBcKs7Q9qOZ0SiJc43znEyOPhz30zadSyGoOYT7JE7NX8A9rh3rxGJ
	DDlBEi9mmlW/RuD5tJVd5LxS6qTtk3fNQIcBb6aKnaZtqjNdkw4Ywf61pLaILH8/uFZjmMYHVpe
	7ZaL+jT57vJZZgxLyJ7yOxlV9ql8oYFsQ4Auy8K5WK9kMaP57ElWwOEKQHcelbab1cJdo8jEO13
	QlAN71VfBY+Mr3hXrfaszDFoMy8rS95tW0++sd4xWaKt2cC7rrhnbEvuZtzfAVGabNav26fuF4+
	srxj/NTMv/9NUsNvDqA4k3L+0ajOENEHiiNycciS0KSqOT9fH7/LDPUQcedUl7FTGoY3+tDlc2V
	gPifOkqlkiYETu3GlFdpwnYBG+V7d9Q==
X-Received: by 2002:a05:6808:1c09:b0:567:c9d6:b2b2 with SMTP id 5614622812f47-57fe9b828c7mr6150682b6e.47.1797214226075;
        Sun, 13 Dec 2026 18:10:26 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm5214902b6e.9.2026.12.13.18.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:25 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: michal.simek@amd.com,
	tanmay.shah@amd.com,
	saeed.nowshadi@amd.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu,
	jay.buddhabhatti@amd.com,
	gregkh@linuxfoundation.org,
	radheys@amd.com
Subject: Re: [PATCH v3 0/5] Fix CPU hotplug and SGI cleanup in Xilinx drivers
Date: Sun, 13 Dec 2026 21:10:23 -0500
Message-ID: <20261214021023.2367586-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204050453.18005-1-ptsm@linux.microsoft.com>
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181027_143216_1F1182D9 
X-CRM114-Status: UNSURE (   4.73  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/5] mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
      commit: 792c7fb778e3
[2/5] mailbox: zynqmp-ipi: Fix SGI cleanup on request_percpu_irq() failure
      commit: 788d57e5513c
[3/5] mailbox: zynqmp-ipi: Remove redundant percpu IRQ disable
      commit: 3e49ea2241cf

Best regards,
Jassi

