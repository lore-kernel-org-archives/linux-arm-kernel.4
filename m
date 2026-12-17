Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB13A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLjuAWWC;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DlrY9SRM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GuEKMA81x4UirGa++no2GEZk5rPCg+6rH7R+gWi/PS4=; b=qLjuAWWCqw8xut
	3Vff81jCYiVO+5fvMtzDV115r9dISyfXu7SeDQYB/AAXGKS8GMb3Wb3J52UdIL+l1AxohXlIH2G3W
	Axyi1Y8DE0y7MEmS82PZsPL47Laz4U/g6tlky0pxuW2jBn8OrGuvjnHEyJXmdoldQn+AFEV2GvlQq
	SWFGT5qqVvSiPnCuqMqFO79oTzoAeoyNea1Vk63hUoFHicn/v4RvQ6oFIMKl6pK+/BFaqbON/pCs9
	N7SBLNjk9oOKe6dmSFuVdyJ5CYAkwpvw/kSYUgErT5GH0NOSOUKssD7iRQMK+KJZMzpjXb81e3vxu
	U2XheWq7XuqXYeajqLlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vl-0000000GRvs-1zAw;
	Thu, 17 Dec 2026 10:41:49 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vc-0000000GRr5-2Kea
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:41:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0529FC072A2;
	Thu, 17 Dec 2026 10:41:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7ADE7604ED;
	Thu, 17 Dec 2026 10:41:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1C7EB103C1F6E;
	Thu, 17 Dec 2026 11:41:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797504097; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GuEKMA81x4UirGa++no2GEZk5rPCg+6rH7R+gWi/PS4=;
	b=DlrY9SRMGsrtDBoQ2gdgQGwV3ne+ra36LegVtl5T4xHUy9ix0BNmu0l2oDRbp+2UgumLVd
	JF+LUrIsbIecPNr9YxtMJwqvpj96mEPWblMWO4K4YqlYq8FsWewqtfKi4t1jyHg9i3hgCH
	kIh0qkfOcTmAVGqKROIRaOa7NFVXMBqllVxSh6dEsAzGmGrZE4MkwzDD1GrtoFqMiwzlLd
	6SRcbWogyu3jxctgQNqvHuwsEuRmtuqnatI6HE2znDoVDJh4mG+9WcWv2Cz4VmdTA7btc7
	arWEl8H1S3F/4FENxBz4sTJVx6bwe945mUDtVvoBNmQWPV9rpgIGYtGLx6cFog==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Jacky Huang <ychuang570808@gmail.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Steam Lin <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO transfers
In-Reply-To: <c352e98d-18d6-4fc2-aa06-76a31407d9f4@sirena.org.uk> (Mark
	Brown's message of "Wed, 16 Dec 2026 12:00:55 +0000")
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
	<20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
	<179692142444.176092.15328537165369399840.b4-review@b4>
	<e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
	<8e654b1f-061d-413a-8c75-267687cbda63@sirena.org.uk>
	<874icdebg9.fsf@bootlin.com>
	<c352e98d-18d6-4fc2-aa06-76a31407d9f4@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 11:41:34 +0100
Message-ID: <87jyl8fau9.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_024146_223862_A95C4397 
X-CRM114-Status: GOOD (  20.44  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 at 12:00:55 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 12:01:26PM +0100, Miquel Raynal wrote:
>> On 11/12/2026 at 12:36:18 GMT, Mark Brown <broonie@kernel.org> wrote:
>> > On Fri, Dec 11, 2026 at 01:19:51PM +0800, Jacky Huang wrote:
>
>> >> For supported SPI-mem operations with native CS, spi_mem_exec_op()
>> >> calls the controller's ->exec_op() directly, bypassing that splitting.
>> >> With patch 1/3 applied, the driver passes the entire data phase to
>> >> nuvoton_qspi_txrx(),
>> >> so a data phase larger than 4 KiB can reach i =3D=3D 4096 and call
>> >> cond_resched().
>
>> >> Since that's the path this patch is meant to cover, I think the code =
can
>> >> stay as is.
>
>> > You just need to pick a slightly different number (say subtract 1) her=
e.
>
>> Are you sure about that? I tend to agree with Jacky. Regular SPI
>> transfers are not concerned by this, it is mostly to allow scheduling on
>> big spi-mem transfers (several pages, up to a block). In this path,
>> spi_split_transfers_maxsize() is not called. The only size limitation
>> that was enforced (through spi_mem_adjust_op_size()) has been dropped in
>> patch 1/3.
>
> This is also called from _transfer_one() which will have an issue if you
> get something like a firmware download going through the device.  It's
> not going to be the common case, it's far more likely that a flash would
> see large transfers, but for how simple the change would be it seems
> reasonable.

Ah yes, I now see what you mean!

Reducing by one the threshold in this helper does not work well, because
it would lead to a double cond_resched() at the end of every spi-mem
transfer, but I do agree that we could have one at the end of
_transfer_one() directly (the existing one in the txrx helper would be
kept, but never reached as you pointed out). With this approach, a big
firmware transfer would also see those cond_resched(). A single 4kiB
spi_transfer as well, but that is slightly less impacting, more
readable, and anyway unavoidable. So I will go for this little change
indeed.

Thanks,
Miqu=C3=A8l

