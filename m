Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74651606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GfdWPCto;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OL9z8EBp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=; b=GfdWPCto1Fgd6G
	YThCg5MliX71dq/nHFE/MSMLKArxmnjLddzmXZUdPsq3hCEW/6QyOcyW2cyS3vq1VUiznIkYhEZBK
	mYZmW+DfWYM585PxPHl5oqRAACwukcXrDOMm291R+zAOPOr3ieEvVH9PEGMcU+ESUJ7MgSCDcT2up
	E273uitlZitFwZqR5VQHeRoUufFA1keLzJwNncgM6OATeUyAq7lWrw9VVpyPauZ2quqkZnZ2a/xd+
	0M0D33ir0pz5KmxBuyJgT2tq8UoAOFAZwEeCKZv1ZrGLK6xk0WrxpjsVl2gkO09K8bbYqH7xhZD2F
	fTzesblhJtOe9hONMaHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchey-00000004gAP-1YmR;
	Sun, 13 Dec 2026 11:22:32 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcheu-00000004g9E-3Ots
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:22:31 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-170135e43c7so4481813c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160948; x=1797765748; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=OL9z8EBpVya8+gsXS4fGnwFLSnaTlibwVpapm+Ah3kZLcY6rDlnzWFdQiQbtgK8hdQ
         SQP1K+emQBu3mv504wHif9OCtGXvIS3nAcsvMyd25lVI+AJolQrJdQ1NjHow81oWdwFd
         FOQ2ApgSfj3XTjCdviC/E9Zp7rk+/qw8vo//VcRvI28DiH99e0PgZP6xeWpqB+HVTlac
         N1s8Lnx6zQTULgmgLq9y931ch07S3CNTwJ4IAxo3eSMWQsX8EO1loOpd0ulCUvCtxikw
         odcSTg+gZlb2E4vQo6Xi72fnn08cIkAvIXvjnsNOy5aLoHVgkE5tnCaWuLitxepD07yl
         X22Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160948; x=1797765748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=WziwOq5AJTIflNI0GiNJy14RlYvDPPHV09bfV8OoywefhS72yTyktpaLKlZY04wvBS
         q6v/S7kvrYvlh03U0uLMGAgBro7jw+WbSVvBxjzdnCeuiHIrR63baTs0r6F0cCIlEdyW
         tCaRiMZ3A0h1/RhAoLYmOrV5paTB9QOGa/tpHux+vk8CodbNnbIbilul1ESa6wKP3yBA
         TSfzIx0qqDDxF2Y8Us5AhZ57L34Gnq6e/K+e/AtvIjA9FnmUFy/MgZUK16EljUEycQqz
         yWasARv5I2GokM8x2RpNWr2yAQGnTO9JbddwGhnSQ9u9IRKBo4pJ+a3SGfmd1oZYWwOq
         o92Q==
X-Forwarded-Encrypted: i=1; AL+hErG4oPTV8iND7G/3c9O1kZk0QRcesWPPLJ9Ar2FD3mklFG7BBG/yZMa+6bnE1Xgz+oklFTLgx4BoP3vrWzBe4FzF@lists.infradead.org
X-Gm-Message-State: APuU4Z8VzAaNcrr/HRHFzWTTiojvRJx81w3Zm/V7s5oTzeyRn5+F7aZk
	u3YbtkkPEMWaNmmYZVvcyB+prO4XXUnZ1gLeJWpjB0N7RrXqcwT4hk60
X-Gm-Gg: AZFdTZcdY9dN5GpyNOjHfmLuvn4X4+4E81R1B6ejnB5xlURXLuE/fkL0ZIp1Gk8VcaZ
	ekXJ3nal49xu+ms2Eu0Tamk4R3VPUVXnY1hLExNp/xHUW3X7GB8ZXMh98z/wK9HpBo4TZPclJuK
	xlOmRke+D9/pjDfd2u+9t2DLGAF3HddAK11DAJZLo0zTyG3N5HhiCACVs8Wf8m0JcadazO9BJTv
	PdlHsXSJhUVQYB2TxDczIND3YfctVUf/gqLOyuhknGG1wS1cr2jOjuBTTmE5ldEZWLa/Tyucc8A
	+qv7RH/64w5lrTlQjfD7n2bO7jGmJ2VlqJBLObx+2Ba97qBAulMAjxJ0NUUuYBYKm6hT5Cdud6p
	C19Joj9/HCH/+Z5mFuPmgomwrCXgovyzwY1KvYwtakLV89y3eCaHJQy/MFGKl9c+3Px3oWlm0he
	sNkD7N/an7XBgsF+1g0iAuYQvk+lXyp+ORp8Ol+ZTs03TWRB0ui5oU+quNwh3W8gNTpvBtF6k93
	Nqp7t+NQLJ5Efajba2gZJ7YAkhFxbZCgYqxWNwl5xZAtvcGrpxbFhTWL1i/bMCK3aTAuW6tLIYb
	d6kAtKrBfAST72aWZQc+jXNGIGZ/nh00x4QwNcyLZHM5U2bL7Dy0Dg==
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr2596606c88.3.1797160947629;
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
Received: from ubuntu24.lan ([2a10:8744:55b8:8f4a:ff78:50cb:64f7:daa9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm13976327c88.15.2026.12.13.03.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
From: Yiyang Chen <cyyzero16@gmail.com>
To: zxyan0222@gmail.com
Cc: alexandre.torgue@foss.st.com,
	andrew+netdev@lunn.ch,
	chenhuacai@kernel.org,
	corbet@lwn.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	jstultz@google.com,
	kuba@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	maxime.chevallier@bootlin.com,
	mcoquelin.stm32@gmail.com,
	mlichvar@redhat.com,
	mohd.anwar@oss.qualcomm.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	rdunlap@infradead.org,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	sboyd@kernel.org,
	skhan@linuxfoundation.org,
	tglx@kernel.org
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Sun, 13 Dec 2026 19:22:20 +0800
Message-ID: <20261213112220.533100-1-cyyzero16@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032228_858682_FD5EC19B 
X-CRM114-Status: GOOD (  13.55  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zxyan,

Interestingly, I have been exploring a very similar approach at
work and ended up implementing a shared-memory-based solution
for fast PHC reads.

> - Is the fixed 10 ms default refresh period sensible, or should it be
>   derived from the PHC/counter drift?

One of the challenges I encountered was the relative frequency
offset between the PHC and the system counter. While periodically
refreshing the base timestamp helps limit the extrapolation error,
it does not compensate for the frequency offset itself.

This may introduce time discontinuities when the base timestamp
is refreshed, resulting in either forward or backward jumps even
when the PHC itself advances continuously.

Similar to the current proposal, my implementation does not
compensate for the relative frequency offset either, as the small
discontinuities introduced by each refresh are acceptable for our
internal use case. However, for a general-purpose interface in the
Linux kernel, I think this is an issue that needs to be addressed.

I suspect that addressing this properly would require some form of
frequency estimation and clock discipline, which might introduce
considerable complexity if implemented in the kernel.

This made me wonder whether the existing auxiliary POSIX clock
infrastructure in mainline could be a good fit for this use case.

Auxiliary clocks provide independently adjustable software clocks
with vDSO support for fast userspace reads. With the auxiliary clock
support in phc2sys, an auxiliary clock could be synchronized to the
PHC through both phase and frequency adjustments, while applications
could read the synchronized clock without a syscall.

It seems that this approach could achieve similar goals by reusing
the existing timekeeping and clock synchronization infrastructure.

Thanks,
Yiyang

