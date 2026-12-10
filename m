Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4416606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J17CLay8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1xgDB5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=; b=J17CLay87vX06z
	qnYf1DrAWdMId4B8+lh4IfwNKTzPzAJ8tGLsFGjazqHV900/jOvlEy2oy/T7KJ/S8i0ufuT4oMVur
	SMoKyZEYVDJoUKvR4Ko5zAVM8Wl01kUjAqlL9lx0evlxOS5a9um2cDocJj6+KMYclenEchaRwe7KH
	h2E5YPGQcgGrKxmqF3UZnT5z/i5JYTzcB8sw/vl8BACOnh7Zu2BwilhQG1Q+E51Py2m+w2fU/WDbP
	eIkWLcVLia8bYq/fRWphLA9qEnpHNoJy9bhTbGSJEST10R8FZsu+9XnwVkGm8JqgXfpU3QmZIRfsL
	CCrK9KSNoDHJaX4kqT2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXLK-0000000Dwao-1shO;
	Thu, 10 Dec 2026 06:09:26 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXLH-0000000DwZU-1HlK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:09:24 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so195827b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882962; x=1797487762; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=;
        b=F1xgDB5KHYud1bRJKGXIPJ7RFLSK5FTcR+2dC9TFrD4TWD1NjXUDTXLaQUxdD6icFw
         MDshjczhJQ8gLLBbyFuFqBnhhTxJObW5bKzTkwyiFTWla9A2cclwHVMYbDURqgatt7xK
         WMqHQMYjS/ychgQa2g/rpt9rf2aa619Whmptcsx0fmXZDnQGz3IThFjh+45KuZf3xn+y
         CLn7J4+1fOoix69uuCOy1/njxloUUfcaRE5wmbCRXQEV8hvc80kgW4vHX5cA7uoWdYnN
         cpbVMt6hGp94PpcXdljZ9EfY9ldUeYMttTR0ysI8/IwrrX5R/C9cxjQmm/c6mm9q97d1
         qV2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882962; x=1797487762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=;
        b=mOXEDwCNtPA685yVPm2XENXXPLPFWk8IrpS1uK+cHxxGjgCjG+8kH+ZSRT+MS0Z1/i
         8PHO7xFWsFKYnX5CMLpGIrcJnCsrFD1t0SZbfwUnf/qj8MI1Zug/Dd3nkK1etsHvVp3b
         VPIXgfcsBQ0gyBsoiKL4lgdgoHjKzSUerMk73YiN8WByqpUMekK+R82Mxc4IcabUrzrJ
         Xn1hwpj2kTXxMs0GsA7QGP8k5icTv/+Ja559KnZnXYnydprRG2rP4iZwa8ADWXHIsBE2
         yXzSMdK4/fYFlfHOV43jiEDcwNYkL++4vDA6dmsEbWtB9oxVxIK+/nf2HaMl6XHTAKOa
         xkXA==
X-Forwarded-Encrypted: i=1; AL+hErFAvO7kqzpDYpoL1uxuahQfilAfCy8MHwApLcwkg9zzIAM0Y1b7Pgyks7fv1G6pye0EIcJyS5DjrFYHQDjok/yA@lists.infradead.org
X-Gm-Message-State: AB4q+uGbqDs7NSmZX0PoOXur6z+P3WYCuU357VGIil5XPS8TikhZ7akt
	wiBKM4bnqb3blhAR/AWL8tl0fUZTlIErzzqxBwQwoAJpR+gEwCRnULP6
X-Gm-Gg: AZFdTZdvIW3AKQSKQbVMCrDVSBByhbgFYrXx2PPuI+UjLzVsLrytbvlkCjFncAwZ8Jm
	sM18eC6YtI0JcG+rn2oBmHv/s1bCFwMs/m+iehZn/FDJqBIsmUkwIkWl3D4M7sWK/Jc1uZIs0JA
	F1gLBa8oU9APjKJLIUmQ5xeXKwuPK+9MRS/AvNvmt5mB6HJAg0acM0qEyEB0fLOOqrVERrykkyH
	QETXSbP0MwAz4LGrK9fLogYWTnFBf71VcwtyvffXc96cLGzv6mmLKWyTn0eGIoq/xQ64Z2S6FOQ
	10XGahhhGk0rhz3uicVgVTJD2+eauqd1aEra9VcwQCTahvrLfWey6smSqnub1JYxaPAAA0yihWi
	lUjVZ+bUDj2xxZIF8B3/nU13S+xNfjqHy2Y1Or/ZHyGn0+Ea0SjZvV0WeEhbfTx4FfZaSk7trjU
	2tJC4a4IsXizTzS15doMXPrZ3Fhc5V0drJX/QEnbiqY+mIFRw6MLf7csOvXoEWdVYt68pQdxssq
	XfXo6ClN/TyVyfZ6t++I1OTM1TzEloAFFP3RRNv5+f1lnNToRhewfPKwR4kYVFEzuxJWF/g5cD5
	VhKLGO7rYbKMf+5FsDMtksbPhxHUW39gww==
X-Received: by 2002:a05:6a00:b43:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e4f718564emr5386945b3a.5.1796882962397;
        Wed, 09 Dec 2026 22:09:22 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035112b3a.0.2026.12.09.22.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:22 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	palmer@dabbelt.com,
	pjw@kernel.org
Cc: Ping Li <leeonion.muyu@gmail.com>,
	cyan@meta.com,
	mark.rutland@arm.com,
	alex@ghiti.fr,
	emil.renner.berthing@canonical.com,
	masahiro@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] arm64,riscv: boot: emit standard LZ4 frame for Image.lz4
Date: Thu, 10 Dec 2026 14:09:16 +0800
Message-Id: <20261210060916.4190227-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
References: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_220923_349987_DA4CD9CF 
X-CRM114-Status: UNSURE (   7.04  )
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

Hi Catalin, Will, Palmer,

Gentle ping on this series. It would be good to know if there is
anything else you would like changed.

For reference, v2 carries a Reviewed-by from Yann Collet, the
author of LZ4, who verified the generated images with lz4
1.8.3, 1.9.3 and 1.11.1.

Thanks,
Ping

