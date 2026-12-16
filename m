Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AB6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RmqwW2SR;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nGziBeam
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBXsOL5fjfOwN2UvsB/ylNDdwCfSkJDbs9ldFFlnOck=; b=RmqwW2SR/aTxHy
	+wOW2XIhRN9MSzJ8DXR9RlkuUEtVW/4MVp+fdh46HqIy5UOl9WIuk6Uaea49sNrnwxg18G3YfCnOF
	j5e/v2ixro9d4XcjxKYIWfnxV8kd4qUptr/6bGLvHLAZIgFDkLrg/9Ru0uv6Lh+aZ8HYsEgHEGEi8
	t016IupsPJIQYWznbCEDbsL8nMJa1NuE8SjLIowGKdLs/eof7qN4I8ZnMz3sKsKLnp8mXoRBX1w72
	oSkUy29plaBeAovRBMdIa5aOMkUtuV3q2QUiSNA6JWExvfyqFtuX8gR0Q1lyDbA6GxtOwc9zkyhdD
	Wq7P0jp+M3LrB0CbkHTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmlM-0000000DUcK-0lew;
	Wed, 16 Dec 2026 11:01:36 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmlK-0000000DUb7-0TsL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:01:35 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5FE1C4E419E0;
	Wed, 16 Dec 2026 11:01:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3458660887;
	Wed, 16 Dec 2026 11:01:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 60DEE103C1DB4;
	Wed, 16 Dec 2026 12:01:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418890; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VBXsOL5fjfOwN2UvsB/ylNDdwCfSkJDbs9ldFFlnOck=;
	b=nGziBeamy0cn5hoK2Ad2vKFTxXrco42Kz0s1y+Ezf5eKzl+t80ddmTAMCoP6Hl1NFxXK3g
	P9t3eNM9ZB1AXAw2Gehz11v94T+ezBJX+Zk0ontPKgjblzRW+nMV5iiyUOZCww7dx/BBob
	PSkk11c4xNaFtDm5sdDUhKA19zk3KU7pNEQdn2JkbBpr7D1dOpwMgzsJKXFfJ9sWWlbAi9
	XXrHUJ6ZR9fyak+VtCWTwAXp8rDYPnRzLJmZiUFYjj3HpeUDBuG7v3MXiUoIRAyFJO9Qf+
	ztp5TRZv9DpnjER5IuHGULklCa971cystVhtCoZ/K/xixp37191L5uJEfVmy1A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Jacky Huang <ychuang570808@gmail.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Steam Lin <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO transfers
In-Reply-To: <8e654b1f-061d-413a-8c75-267687cbda63@sirena.org.uk> (Mark
	Brown's message of "Fri, 11 Dec 2026 12:36:18 +0000")
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
	<20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
	<179692142444.176092.15328537165369399840.b4-review@b4>
	<e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
	<8e654b1f-061d-413a-8c75-267687cbda63@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 12:01:26 +0100
Message-ID: <874icdebg9.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_030134_294754_88E00105 
X-CRM114-Status: GOOD (  18.22  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On 11/12/2026 at 12:36:18 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Fri, Dec 11, 2026 at 01:19:51PM +0800, Jacky Huang wrote:
>
>> > > +             if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
>> > > +                     cond_resched();
>
>> > This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
>> > transfers but the driver asks the core to split the message into chunks
>> > of that size so it should never trigger.
>
>> Thanks for taking a look. I agree that the condition won't be reached on=
 the
>> regular SPI message path, where the core splits transfers into chunks of
>> at most 4 KiB.
>
>> For supported SPI-mem operations with native CS, spi_mem_exec_op()
>> calls the controller's ->exec_op() directly, bypassing that splitting.
>> With patch 1/3 applied, the driver passes the entire data phase to
>> nuvoton_qspi_txrx(),
>> so a data phase larger than 4 KiB can reach i =3D=3D 4096 and call
>> cond_resched().
>
>> Since that's the path this patch is meant to cover, I think the code can
>> stay as is.
>
> You just need to pick a slightly different number (say subtract 1) here.

Are you sure about that? I tend to agree with Jacky. Regular SPI
transfers are not concerned by this, it is mostly to allow scheduling on
big spi-mem transfers (several pages, up to a block). In this path,
spi_split_transfers_maxsize() is not called. The only size limitation
that was enforced (through spi_mem_adjust_op_size()) has been dropped in
patch 1/3.

On a 2x 4kiB pages transfer, I would expect this condition to trigger
exactly once (essentially in the middle). With the condition changed to
4095 it would trigger twice (and also once near the end of each single
page transfer, which is clearly not what I expect).

Maybe I am overlooking something but I do not think the spi-mem path is
splitting transfers and the condition should likely stay as-is.

Thanks,
Miqu=C3=A8l

