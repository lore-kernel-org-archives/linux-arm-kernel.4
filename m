Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33490606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pS/Mve6l;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bC7Z6jfJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aLqaVQ59bINs59zksVH/P54aElEo4p/BFWZbElK9APk=; b=pS/Mve6lC5tXBLr7iARe5ojGY/
	n3kSS+8N+pB7pbg2UuLjCWi4gYRHsW8WIdfvichNXMufDq877gnXp1rJvXRprmXfBO8/ULBsaULyQ
	rPbBXBFtmXMfzcYzqHBtgMVAUb+X9U9QTk63lwxfclkCLzhdlsMNSO3k1+eqj/MlXuudbyJhTfmBf
	UfflR3sgkGrsc6QsUONGAXhX1Oci02EAHpHJAPjPzx4IfhppcaL7eWwNCnCOU2mrn2kXXOc+Jkzia
	lDGq3SmYDQewH4vvrPEbCvP2W1yKsf6EAqOxq9ptmUhTGawXNYKxuQwS2bXObm3hDpyfS/DCP5xsJ
	Xv8BH5Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwac-000000008di-1f6j;
	Fri, 11 Dec 2026 09:06:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwab-000000008da-0SKv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:06:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 740FC43F3E;
	Fri, 11 Dec 2026 09:06:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D551F0092B;
	Fri, 11 Dec 2026 09:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796980012;
	bh=aLqaVQ59bINs59zksVH/P54aElEo4p/BFWZbElK9APk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bC7Z6jfJQhO80ntfD/eWVJBy/52xwZAffPzWbUfwuF1WZO6U6gbJxoHvL0TeuotI2
	 foR+ZZj+bLGGV8+X0HkXqOVr9nuMm8g1xjT4UEfSjXrFyHd4GE95+WHIuOKKLLFpVf
	 E0dEGsWHRVz7KXiUOs8g2McM2bRw1FpSCrVMzRAg=
Date: Fri, 11 Dec 2026 10:06:48 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
Cc: sindhukapuganti@gmail.com, krzk@kernel.org, peter.griffin@linaro.org,
	alim.akhtar@samsung.com, linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] serial: samsung: Fix clock name buffer overflow warning"
Message-ID: <2026121133-cable-bulldozer-e644@gregkh>
References: <20261210204718.290615-1-sindhukapuganti@gmail.com>
 <76c5902b-8bf1-4c8a-941c-cd43a2f44b02@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <76c5902b-8bf1-4c8a-941c-cd43a2f44b02@kernel.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 08:51:17AM +0100, Jiri Slaby wrote:
> On 10. 12. 26, 21:47, sindhukapuganti@gmail.com wrote:
> > From: sindhu Kapuganti <sindhukapuganti@gmail.com>
> > 
> > The clock name is generated using sprintf() with a u8
> > clock index. The existing buffer size may be insufficient
> > for clock indices requiring multiple decimal digits.
> > 
> > Increase the buffer size to accommodate the maximum
> > formatted clock name, including the null terminator.
> > 
> > Signed-off-by: sindhu Kapuganti <sindhukapuganti@gmail.com>
> > ---
> >   drivers/tty/serial/samsung_tty.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
> > index 7ce8f2f993e2..2578924680b4 100644
> > --- a/drivers/tty/serial/samsung_tty.c
> > +++ b/drivers/tty/serial/samsung_tty.c
> > @@ -1335,7 +1335,7 @@ static void s3c24xx_serial_pm(struct uart_port *port, unsigned int level,
> >    *
> >    */
> > -#define MAX_CLK_NAME_LENGTH 15
> > +#define MAX_CLK_NAME_LENGTH 17
> 
> How many times will I see this.
> 
> NACK

So many :)

It's a nice "test" for dumb llm bots...

