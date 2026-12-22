Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80176606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OV+fx0DN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l/sbcwMrg8nAzcAKI+VENYHOz52dOCwOIJEZ4y2eZpI=; b=OV+fx0DNLVfJ+FD5rsRYMLbsR8
	w2yrpbZ1PQGFdxVIK64TLrktFmDVMSQxVVOrT0UfNs3VYVdzOx2U1VtYreexLzmGv+Pe43MsgPLVQ
	4ETCbNfSotbAR81GkDx/u/cwZ8PHeeObKaD6clq/ekLHK9fBkReqfFKhByPD5Ly3YiGmtwCeuzVPl
	fX0T7HGcvn5wBUGCtVwuxCErlxL+7zn/kHWybx0cfRHAW96zrCg/I/kvfDABwMxo1TBrHSzHG3+G+
	PjKnpZxqDlnRVdi9ephWoTFureeN25ApaYivSRb76K6OrZCoOHJqZ6tNsNCtE9PlGLRiWeOrTWIr8
	9Gp2Db8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwzL-0000000ANrA-1vb8;
	Tue, 22 Dec 2026 10:20:59 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwzJ-0000000ANqS-14n1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:20:58 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfvH7-000000005LP-3tTd;
	Tue, 22 Dec 2026 10:20:52 +0000
Date: Tue, 22 Dec 2026 10:20:46 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Yang Siyuan <hsyysy@163.com>, Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] watchdog: sunxi_wdt: stop the watchdog across system
 suspend
Message-ID: <179793472232.162685.10946289177337190571@makrotopia.org>
References: <ece4aa08-fb86-4f76-b4b8-a9351a71df14@roeck-us.net>
 <20261118005048.385059-1-hsyysy@163.com>
 <164e54ff-8a1f-4841-92eb-7fe1b7815a64@roeck-us.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <164e54ff-8a1f-4841-92eb-7fe1b7815a64@roeck-us.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_022057_292053_ABD93331 
X-CRM114-Status: UNSURE (   6.42  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 08:24:27PM -0800, Guenter Roeck wrote:
> Applied.

Could this be marked for stable?

Any s2idle suspend longer than the 16s timeout ends in a watchdog
reset on effected platforms; with this patch on 6.18.y, suspends
survive normally, and it applies cleanly to 6.18.y and 6.12.y.

