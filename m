Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707FB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cToqBZ1x;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=MDv3pUX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pR6uL00irN0P/qYViO46HzxVK2aWcEMH9LkAg6jB76Y=; b=cToqBZ1xanB3uu
	cloTN1idP9zPchqpFeI3PFCKt/dG05KSTRFnlb/eJRRW0DC+9/T9T4eqHmI7u1aRlJ6UfGERLQwRQ
	qoGVhHzazzOCBk8COlPuTjvPuA2iBAxCREScYogGYiKHCKbPOwcWuTIxYCVYwN64jeOMQElMDu7WO
	zUhruKPZNV9gnQzbrt4oTuBsb2eM9ATWBHWH8hgc3UwhTUQuCAR7Iik98ZaQMHpa867XTCiqz2Ta1
	GWg1FnVBIgb1Jydco9xjVKG0WlN6AmC3aGTCDuOK0UWg0hJPJsFsus/tWTx4G2aZKQdY8178KZZBk
	h0baCUP4+d9+lUf82LWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS7Q-0000000DYod-2AvJ;
	Thu, 10 Dec 2026 00:34:44 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS7N-0000000DYo7-2QrQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:34:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796862879;
	bh=pR6uL00irN0P/qYViO46HzxVK2aWcEMH9LkAg6jB76Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MDv3pUX6UsGdevwD7vRwbQKsgbhW4IB3mf9ery5SUZJwFpl3iOzb1wc1PCTG4Egq/
	 WO6y1WItnwWOiRJFay6PnoiGiLRwyMxj90qZDm3XnE+VPhnmHAh7WWmyA3p/xlqCN+
	 g/SDwAWDPKZY9VB5aAZN8tL6EstiyTy+7/lSGaAdYa3QJ84rVVMfJwVUNsG6RNnuAn
	 66yqGKX1qRrV7KSquGwJjzgnoQ5GO1CA9nbJBG0/MxJBumSMZ8AM454671kU6bxJFm
	 0VpEnjkWR2e5AkW1GCpeyXGfMeDGoYXgU2kQrWofHBLQkLbbE3tp8hoMZC3xrAlS11
	 urg0JEl5amYBg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 391B86017F;
	Thu, 10 Dec 2026 08:34:37 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Jammy Huang <jammy_huang@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260723-upstream_g6_dts_uart-v2-1-4951ae6b4ac4@aspeedtech.com>
References: <20260723-upstream_g6_dts_uart-v2-1-4951ae6b4ac4@aspeedtech.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: g6: Add missing uart nodes
Message-Id: <179686287718.2075584.716685275384052627.b4-ty@b4>
Date: Thu, 10 Dec 2026 11:04:37 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_163441_813698_EDAEAE9F 
X-CRM114-Status: UNSURE (   5.04  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 23 Jul 2026 11:48:34 +0800, Jammy Huang wrote:
> Add nodes for uart10/11/12/13.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


