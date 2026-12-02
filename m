Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126A3606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1ZIt6E+;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OAL34w89
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XHrH+AlkAQQ8nEUvcL8liUEX7rc0bet4D3VbPNTM9sQ=; b=U1ZIt6E+xN+yne17cHcx+AJJns
	WtYZFALbRK9KKBlnScdBlPCaSxyIgyPrnKKgNRs7k/KSWazN5REdBvGRQhpZjUKRMNF3HD/DncH9g
	bWKdEapzfNU22gf2UmnIVJN5Z6hKTyWfMBcebQQapaj6x0iblY8/yjBzwi8K0r5lGekqDR2rtjkU3
	CdSIhdS7LtGxApBX1P4CtGCHgEeopQxiFg/mmeF0TfPYUk9tsVaVuAzFCzBzOlZY6BlHmq4aoKnSU
	cCJVy1d1sL2mRh/DjIXX0dC9SE+WpcF0NwKgBorVzhB1NJ0KtdZSHtELiQYaC0sYK3kDtfQBaXPeD
	a7TmSUFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjOu-0000000BT4W-3hnZ;
	Wed, 02 Dec 2026 12:25:32 +0000
Received: from out-127.mta0.migadu.com ([2001:41d0:1004:224b::7f] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjOs-0000000BT3Q-1lKb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:25:31 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=XHrH+AlkAQQ8nEUvcL8liUEX7rc0bet4D3VbPNTM9sQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796214326; v=1; x=1796819126;
 b=OAL34w89C4b1C8BZ5aNycg0qUk2GwSRuD+agbj42uGrkkKn72WCOFf+to986A30u85+yPLAw
 D9lHJB5KXxaauRa8FSD6g2ai22YsfWWDBS0ONsSIiKBmr2ER9jSLXnHwyWV3CqH10jjvfJDn0U9
 4idLx5E3TONgkUhdhnJozHiY=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 70e3fe9e560edccd;
	Wed, 02 Dec 2026 12:25:26 +0000
X-Mizu-Trace-ID: 70e3fe9e560edccd
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4276e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 04:25:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFfQlWrnP2K9NnzWiZTXoYrAgfb/SOKOsCX61x+2IlmkW+C1LGHO67oFjT3Cu9uYNuxlhrpcBv2k9nwqtqDiL4K@lists.infradead.org
X-Gm-Message-State: APuU4Z9EG88qw6GAnwoHaUIUU/MJtxKB+MkwIBEvNVlHsRCrkGgs7xBc
	N4OGVYDg3vQzHPbHHiL/Moa9Q65AcA8H4hJv0BVqTbsD1U/FEfNNawvjed5N4XkuvHpbaBKgqw6
	BOagWKDOEA24ip/mnPvYdTPCG9mI5UJqwEbhlMb6O
X-Received: by 2002:a05:6512:3b88:b0:5c1:4bbb:487c with SMTP id
 2adb3069b0e04-5c36df3ca1fmr143723e87.1.1796214324946; Wed, 02 Dec 2026
 04:25:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-7-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-7-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 12:24:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzOv0oEFz0TxODFOHqcRPu6HYFWeXtP6zFS0A4rcJ0s+Q@mail.gmail.com>
X-Gm-Features: Aa3M54pwhyM-kT7QSrJrR4HIEjA2Au1wlMiJngBr3eD3dJJQwNt2sA3PBlNlYOA
Message-ID: <CA+EHjTzOv0oEFz0TxODFOHqcRPu6HYFWeXtP6zFS0A4rcJ0s+Q@mail.gmail.com>
Subject: Re: [PATCH v4 07/13] irqchip/gic-v5: Use firmware node name in ITS warning
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_042530_662651_DA7D20C3 
X-CRM114-Status: UNSURE (   9.79  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> The common ITS initialiser can be called with an ACPI firmware node.
> If firmware leaves the ITS enabled, the warning dereferences the DT
> node pointer, which is NULL on that path.
>
> Use the firmware node name for the warning and drop the DT-only
> pointer.
>
> Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

