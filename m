Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14943606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=np7KgXJo;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Uq6uPlls
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PMjscrKbhpty+FB1gE2GrcYI7Z85QouE8BGC2pBEda0=; b=np7KgXJobms36Q9mDU/bhP30qX
	trrDqVCTFbaUp7k9s4K2/jsOkyMlOlXRItiUBeWWtP21l6meeADXRR7a9nOf2MlAe75Y4zxxain0c
	KQmq7PwYXEFwBYUhb7Ne9/oUnQkt5JuYvd18uHrA0/OjIC7oFKi47GgJlWQQRZ9y8T9nF0AEbwsIe
	N/2dN20GnHDJRAsgHnrfzpg9MMR4EcdoduNF4w85sSs5f0VnSB7a5hzhRgh9A/ZmVptWNmQUnWWjw
	hEnfAdnm/AA5lEm5xfNs58o0VeiwcvRB6t/WrkymqLHxyL1/MhLNrhjQzmO5NIiXIHjzdO4tekJo5
	bt2oky5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTVg-00000001eLc-062o;
	Fri, 18 Dec 2026 08:40:16 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTVb-00000001eKe-0CaL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:40:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=PMjs
	crKbhpty+FB1gE2GrcYI7Z85QouE8BGC2pBEda0=; b=Uq6uPllsqC1SCkaTkIUW
	9GdM/N7zpGsrbl0OzUcjYoD2uD5zcKHB/ILujYxp3qMBGddC/Td4Wi/4AVm5Qp9L
	J+4Gptohyi7EbNUe4vXHI/iHd2Gt8V9DLIIP/QenLfobOuUaLVk75hLdQdFozFEk
	AGCc4HgeWia7R9Ds1PuWsXjv3BCupzKgd5X91yXa23Hbq+qUFaBe5swqv8AfzGF+
	7uFQ/evAfZdhW+3YsuQfGAUKR2yN33ca7bJHt4pkKTJICbHlDmbJyBciALGNdRsN
	3Ul3prZ8TCaX09VHtmR1i0Z4cSrhC9kPgtBZRXnnl+k/u1ZDLphk5X8jM6+KXzS6
	eA==
Received: (qmail 220163 invoked from network); 18 Dec 2026 09:40:09 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:40:09 +0100
X-UD-Smtp-Session: l3s3148p1@9omedORiLIQujnuQ
Date: Fri, 18 Dec 2026 09:40:08 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayTxaFVixpolwF0E@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
 <ayGx2ThOTEi75Ubq@shikoro>
 <ayJBCq0d8AGd9F_I@gmail.com>
 <ayJnOxvoc3Jw1YXu@shikoro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJnOxvoc3Jw1YXu@shikoro>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_004011_381905_8902C3D1 
X-CRM114-Status: GOOD (  10.05  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:26:03AM +0100, Wolfram Sang wrote:
> 
> > The reason for this choice is to remain reasonably consistent with
> > MUX_IDLE_* in include/dt-bindings/mux/mux.h.
> 
> I see, makes sense.  But then, the default value should be something
> like -65535? Otherwise, a new addition to the DT binding header will
> break the above assumption.

Seeing this comment in patch 8

"/* I2C_MUX_IDLE_UNKNOWN is internal to the mux core. */"

we should maybe move it out of the header into the core source file?


