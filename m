Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D7C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m8SQXQAZ;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=i99L2Fax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	Subject:Cc:To:Date:Content-Type:Content-Transfer-Encoding:Mime-Version:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hW/uilF2xNvCjHXotDmjhG0GozEreiyBdwTvSbGmeYo=; b=m8SQXQAZOvbV/K
	4WlnWc+Ua7Jwxh3BWhpAwJthIUmfe3M+oKIiKHELGMP0aTvUtG3BspQjoTkmqsQzUswV6OiWSoveV
	KK4Ndg5KdIGnoPXbXqU5rL6VkLa58WyPvYmtPNFvstzEOp56KBmeEFKG/G86Djo7QYcmXmHT0ESIo
	okAjLQtTejnfFy/9m5/f6JwrA8Y0/CZuUtY8NE2DDs5ssBQ6nz0Ua+W/a2vyPNigPmlF7AL63bxT1
	oMpfSyIoSqTB/Ngtmcq+8RVF1sC0plvwztCujHwAfPcyjm4g7/nvv0EnRtEHTN6Nchd/JzVHHQ3Ja
	LPPIA5l4yWfk+mqK5UJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjecS-00000001cLv-2y4A;
	Fri, 01 Jan 2027 15:32:40 +0000
Received: from out203-205-221-249.mail.qq.com ([203.205.221.249])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjecO-00000001cLD-3lvk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:32:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798817546;
	bh=hW/uilF2xNvCjHXotDmjhG0GozEreiyBdwTvSbGmeYo=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To;
	b=i99L2FaxyRAOPdd2WhA0GmbwwAgB9XfnxXoZ5WoIGhIHnoxdGI/m+YJc9d9hfkVQ4
	 mUXgeXBxdoBdsZXj6XARhLLKjMIOFpnpDFtlqq7tyrSa2xG9r7xLFLNHYsnR6ig+26
	 7ki9/sl2q/eBOR5z9hHU1Rj9sG5OHT4npaf1eXpM=
Received: from localhost ([2409:8a55:4e3c:b270:2c74:16b3:be90:1bd])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 816A64EF; Fri, 01 Jan 2027 23:32:22 +0800
X-QQ-mid: xmsmtpt1798817542tiflccc2q
Message-ID: <tencent_20A5085B924DFD05A76C571E20EFE1051F08@qq.com>
X-QQ-XMAILINFO: MJf32pulH481bUYxgWHCJL+JTTiAcvGK56AHZMYe/PIYC/alRqkX8hgJ5wFUUR
	 jZvmfdJ/jAJkzWIiqubMd6soK0pMSgoPIIrIoqZS2hoHuX6NYk0mUPbpR0wLGYPYZAc7uNcTILct
	 vLnHmcdSQw6yYoZP+crUT3Q6mkKSDKoQkLr2CkFJZJpfDo4NEDEw2gVL/l4QTtyd5SppVBQfYdcP
	 OskOZN6Ug2c107BzNddNPjK8W3h1IOYGaYN+xI3nQIwAsyMvt0fwMElV4WSaRW8CGc+Fha0eLbDX
	 5+3so4gJpqo7/cYyJqIiDejhTNBbr5637ajrpNqZMwSW0ypsTl8WHV7OdychCDHflw5+KzJQJRpa
	 2wWYEC3qhPJGI5Utr0HQ5LecUjd3IljzjJTtOf7YmqIxY1rbSTOdGaMj1qDpZcA3Tx4AqxqL6zje
	 xoWXZNJ8ATs0bLliY24NjXmOC4FInpQEOhm5RI6O5WeXw7TXPwqjAFJrFiJjuoovi8GQ8bjlbBU9
	 q8FDFB/z2jBu4Ybtnc/xQhCAd1uA/MhV644CYbk8wgj+EoNaSrdbMvxVWREl4ymHhSFA7YV2d2yj
	 IUHwE4RhyHG/QV8R1GkKRysb23KZkUZg8Ur3pClBBEDkU226cgVqb4O8UUsK2Yvm+ve3oAg8t6Ew
	 cQRsgmGjlRfU+uwY/GF751mwvEOuI5/psxWDuyn+X6etL2KX3E1Aahj/Qbs1cfAdjI49fxZ/oJjP
	 jL+ZDaKbt/1waAhpINMyXBnxMDQGPz+rBe1CaQzv247Zp4Dg5jXEuacQruDkEUr1/VvNt9liukfQ
	 EIHWuL/kK8AzpWBUmH49XXBcBRDnovVRTkr4ykRsaqYlcF56s/0KpcGf3/bFtPHoLL5IvuLIrAVG
	 KSr8D8o+L2+F2kE3bwKU+QT8BnFosNkG0BSZSUeMpbsCZRVBknKjiXZ14PjLhXk9ziOItB8kWogl
	 M3Ai0Sc5KGupuHUI1eik50tzVYMzQbQhjjp0b8PSv92ocGnuckTRQIQi7P2L3K99Lk7SWsCnpum9
	 kiSe0gbTUxzIoxLrLPAsib0npcZ56uPYV9nVbICt91WCEZ8PGWKKDsOXRlRRkat87195Vqc/sXIi
	 8XRnBJyn73vLVSQpjcNFVAPEOaW2vibZeEjfnQ
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 01 Jan 2027 23:32:22 +0800
X-OQ-MSGID: <DNZVLN2BLKEG.2I85DJF13LIPK@foxmail.com>
To: "Jakub Kicinski" <kuba@kernel.org>, "conleylee" <conleylee@foxmail.com>
Cc: "andrew+netdev" <andrew+netdev@lunn.ch>, "davem" <davem@davemloft.net>,
 "edumazet" <edumazet@kernel.org>, "pabeni" <pabeni@redhat.com>, "wens"
 <wens@kernel.org>, "jernej.skrabec" <jernej.skrabec@gmail.com>, "samuel"
 <samuel@sholland.org>, "robh" <robh@kernel.org>, "krzk+dt"
 <krzk+dt@kernel.org>, "conor+dt" <conor+dt@kernel.org>, "netdev"
 <netdev@vger.kernel.org>, "linux-arm-kernel"
 <linux-arm-kernel@lists.infradead.org>, "linux-sunxi"
 <linux-sunxi@lists.linux.dev>, "devicetree" <devicetree@vger.kernel.org>,
 "clabbe.montjoie" <clabbe.montjoie@gmail.com>
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
From: "Conley Lee" <conleylee@foxmail.com>
X-Mailer: aerc 0.22.1
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
 <20261231110023.06772667@kernel.org>
In-Reply-To: <20261231110023.06772667@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_073237_484964_C66C6E56 
X-CRM114-Status: UNSURE (   8.06  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Jan 1, 2027 at 3:00 AM CST, Jakub Kicinski wrote:
> On Tue, 29 Dec 2026 18:32:07 +0800 Conley Lee wrote:
>> Add TX DMA support to the Allwinner sun4i EMAC driver and enable the
>> RX/TX dedicated DMA channels in the sun4i-a10 device tree.
>
> net-next is closed. And this submission needs to be chopped up into=20
> multiple patches. Please do that and try again in ~a week.

Thanks Jakub. I'll split it up and resend as v2 once net-next reopens.
While reworking it I also found several bugs in the existing RX DMA=20
path, which I'll send to net first as a separate series.


