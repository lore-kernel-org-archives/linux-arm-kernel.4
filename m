Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EF2606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkyDjSHg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvswxORo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gAgCGeeGg6v81w13SdZL/ZKU+aVbVqd4uH85d46HQz4=; b=rkyDjSHgBIy6ShFSKTb+EaQQIy
	7IpYy5oL/jh2omrvDXeQgmaawt/KaNWEOokLvO8a6tEkfB2yT0FP9ZIsT6pnxF5leAd+SzjO8cJ2G
	pdZnK9uxOsdYPVZ7Qs0CvNMBEM2gpyZ8PDnhsOohYcaxrGZD6F+UgbyG39lGfTUVhqrSM+Muy/PIs
	3SDj7p49XDoNfLdGsbPPBmOJDzzczyDjPS9SJ543LGdXCpAeEkoNd0NTsb8HCMITHMF5e3KVkh9vu
	fIz/YDDGx26ukdr6jN5tn0RvpxgGP9+AN6t2WMmNOhr8Ovur7xWWF9dda5ZS0uN1fLnb+z4pnCGTm
	j4TjFMAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOyU-0000000A3L1-2x1N;
	Tue, 15 Dec 2026 09:37:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOyT-0000000A3Kv-1WG3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:37:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A92B54350A;
	Tue, 15 Dec 2026 09:37:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90791F00936;
	Tue, 15 Dec 2026 09:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327452;
	bh=gAgCGeeGg6v81w13SdZL/ZKU+aVbVqd4uH85d46HQz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DvswxORoi7hmAvqDUbDKy1RJMheRWaTdqR/CKatBE0DUBIZzAkBsTAElhASMRp/ix
	 ReeNT3jmRMY+WhMyYyHactQC71t/BIbeboLMCASFn7Mzh3XbZ5OpE870I7+40u2bJO
	 ESHRxmAq7Aeo9Y3L1QWarSV6QUS9t9RJC+y5+FFwzBX7b910ZzD6OV9CKEYFcL+QxW
	 DwEqqhta/TCZcTiNr7kG9QflwZ3EPAzxI9oofHim/JUE/PMbQq0CDEqlwFYJN2NcV+
	 AT+XG/MyAgzr50VQfwlhlNXK1IxSQ6K92OymWKgjf6g71csC8fHGrzIDu+kqubfe7Z
	 t8U9fF79M0sPA==
Date: Tue, 15 Dec 2026 09:37:26 +0000
From: Lee Jones <lee@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Grant R. Guenther" <grant@torque.net>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alexandre Torgue <alexandre.torgue@st.com>, ATI Inc <hyu@ati.com>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Hannes Reinecke <hare@kernel.org>, Jeff Garzik <jgarzik@pobox.com>,
	Jens Axboe <axboe@kernel.dk>, linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org, Mans Rullgard <mans@mansr.com>,
	Mark Miesfeld <mmiesfeld@amcc.com>,
	Niklas Cassel <cassel@kernel.org>, Ondrej Zary <linux@zary.sk>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Stefan Roese <sr@denx.de>, Tejun Heo <tj@kernel.org>,
	Viresh Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 0/9] ata: Fix probe unwind, DMA, and lifecycle issues
Message-ID: <20261215093726.GT4353@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
 <dc29e41f-48c1-4f07-ad96-0fbe57555644@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc29e41f-48c1-4f07-ad96-0fbe57555644@kernel.org>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Damien Le Moal wrote:

> On 12/11/26 20:40, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series fixes nine probe-unwind, DMA-mapping, error-handling, and
> > lifecycle bugs across libata and ATA controller drivers.
> 
> I applied 1 to 4, 6, 7 and 9 to for-7.5.

Thank you Damien.

> Patches 5 and 8 had comments from Sashiko that I think are valid and need to be
> addressed. Thanks!

I'll look into those right away.

-- 
Lee Jones

