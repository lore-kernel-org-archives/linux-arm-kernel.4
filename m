Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08240606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 03:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCJLfLkF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEcjwPzw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y6eyriochvCFo1a4phwC38QVIH/jbLIkAOg7UXdfUG8=; b=lCJLfLkFP7A5unFWMSo6U5591m
	6AR8JzpjiUjxDvacYvtL3gRuUitSyB1rUWPbXzmgdsG6SYL3UerV/GLmSyNFTwF8E2ip7MLnGez3W
	V6VL7BiOmQnt3YhufQaSHOZ1fcUu+rbXAjL6nIW2hqY4HNN88Kh//RClIpHnGT/IAvJC7AfDrNrkD
	QzCnHulknf2gKjEsC6bSOYeDOqSdBJmdwlf6QCJnHwbmHDsYc9kDbcFTjBuGHoEpt57v/t1T7zgFf
	p8oS44mgeVuCb+io4V5bbI9S6YJ958AWTWwunviMTJieJcNpaWJoNPLWSc/E9g53Ztt0usRS6GRER
	rvWVxHgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca11-00000003ubX-2Y8f;
	Sun, 13 Dec 2026 03:12:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xca10-00000003ubO-0Ilj;
	Sun, 13 Dec 2026 03:12:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6073D4009C;
	Sun, 13 Dec 2026 03:12:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6155D1F00936;
	Sun, 13 Dec 2026 03:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131565;
	bh=Y6eyriochvCFo1a4phwC38QVIH/jbLIkAOg7UXdfUG8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GEcjwPzwVTqd8xzbkz8OltOK5JqVbVZKCtPDvQeQPcQ2CMKd5DdVA6BIB48EN9fCH
	 Nu33/Iy6O9KaMmr0y2XH3pm//2G+854fIfncveYNl8w1UIdQuZbszGC8Z/iYQHDeiT
	 kl/n+c8/7ylLCmSgG4yjS0bj5T4cJp2b2n7Y8yx/RumRQpFgc8Ibb/8hVWxk37qcM+
	 6PcQ1xiDiJwHtRYAV0+VP7Wk7goTouZDaLsLiA9YhxtQatA73mSs6hJ9OG3/a8SWXx
	 0JFzcAnpJosiq8C50w+kzr5J3r9+5zOq7kNBmv+LeW6xwmtYIL6HYw0mWm3AWYhcdW
	 HszKPHBL0rERQ==
Subject: Re: [PATCH 02/10] can: can327: Validate DLC and skip payload copy on
 RTR frames
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: heiko@sntech.de, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 davem@davemloft.net, peter_hong@fintek.com.tw, waltje@uwalt.nl.mugnet.org,
 akshay.bhat@timesys.com, akpm@linux-foundation.org,
 andriy.shevchenko@intel.com, casey.fitzpatrick@timesys.com, chbe@kvaser.com,
 1579567540@qq.com, gregkh@linuxfoundation.org, henning.colliander@evidente.se,
 jakob.unterwurzacher@theobroma-systems.com, extja@kvaser.com,
 johan@kernel.org, kernel@pengutronix.de, support@kvaser.com,
 loz@holmes.demon.co.uk, linux-can@vger.kernel.org, mkl@pengutronix.de,
 martin.elshuber@theobroma-systems.com, max@enpas.org, socketcan@hartkopp.net,
 paskripkin@gmail.com, pengpeng@iscas.ac.cn,
 philipp.tomsich@theobroma-systems.com, rdunlap@infradead.org,
 haas@ems-wuensche.com, mailhol@kernel.org, wg@grandegger.com, kuba@kernel.org
Date: Sun, 13 Dec 2026 03:12:42 +0000
Message-ID: <179713156289.3133.8725292172489727534@kernel.org>
In-Reply-To: <20261211134857.3855305-3-lee@kernel.org>
References: <20261211134857.3855305-3-lee@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "can: can327: Validate DLC and skip
  payload copy on RTR frames" blames the skb overflow in…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch.

--

can: can327: Validate DLC and skip payload copy on RTR frames

This patch rejects a DLC nibble in can327_parse_frame() for which
hex_to_bin() returns a negative value. It clamps the DLC with
can_cc_dlc2len() and skips the payload copy for RTR frames.

Closes: https://sashiko.dev/#/bug/linux-004d8a99-1cc3-4f80-ad57-254fe43ae341

> In can327_parse_frame(), elm->rxbuf[datastart - 2] may be a space
> character (causing hex_to_bin() to return -1, which wraps to 255 in
> u8 frame->len) or a hex digit above 8.  Because RTR frames bypass the
> subsequent line-length check, the payload loop then writes up to 255
> bytes into the 8-byte frame->data array, overflowing the skb.

[Severity: Low]
Is this description of the cause complete? Before this patch, non-RTR
data frames could overflow frame->data[] as well.

rxbuf is CAN327_SIZE_RXBUF (1024) bytes. can327_parse_rxbuf() only treats
a line as garbage when it fills the whole buffer:

    if (len == CAN327_SIZE_RXBUF) {

So a line of up to 1023 characters can reach can327_parse_frame(). The
only bound on the non-RTR path is:

    if (!(frame->can_id & CAN_RTR_FLAG) &&
        (hexlen < frame->len * 3 + datastart)) {

When frame->len was 255, that bound is 771 for SFF and 779 for EFF. A
long enough hex/space line passes it without any RTR involved. The loop
then writes 255 bytes into the 8-byte frame->data[].

DLC 'F' behaves the same way. frame->len is 15, the bound is 51, and a
non-RTR line of 51 or more characters writes 15 bytes into data[8].

The can_cc_dlc2len() clamp closes both paths, so the code change looks
right. Could the commit message say that non-RTR frames were affected
too, so stable and CVE triage get the impact right?

> diff --git a/drivers/net/can/can327.c b/drivers/net/can/can327.c
> index 90f5e35f3c8f9..74910ca2391db 100644
> --- a/drivers/net/can/can327.c
> +++ b/drivers/net/can/can327.c
> @@ -460,7 +460,12 @@ static int can327_parse_frame(struct can327 *elm, size_t len)
>  	 */
>  
>  	/* Read CAN data length */
> -	frame->len = (hex_to_bin(elm->rxbuf[datastart - 2]) << 0);
> +	i = hex_to_bin(elm->rxbuf[datastart - 2]);
> +	if (i < 0) {
> +		kfree_skb(skb);
> +		return -ENODATA;
> +	}
> +	frame->len = can_cc_dlc2len(i);
>  
>  	/* Read CAN ID */
>  	if (frame->can_id & CAN_EFF_FLAG) {

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch. The
DLC nibble now gets a negative-result check, but the CAN ID nibbles
right below still use unchecked hex_to_bin() results:

    frame->can_id |= (hex_to_bin(elm->rxbuf[0]) << 8) |
                     (hex_to_bin(elm->rxbuf[1]) << 4) |
                     (hex_to_bin(elm->rxbuf[2]) << 0);

The EFF branch does the same, with shifts of up to 28.

The hexlen scan accepts ' ' anywhere. The SFF check only looks at
rxbuf[3] and rxbuf[5], and the EFF check only at the fixed separator
positions. So the digit positions can hold spaces, despite this comment:

    /* From here on all chars up to buf[hexlen] are hex or spaces,
     * at well-defined offsets.
     */

For example, the SFF line "    0 " passes every check. The ID becomes
(-1 << 8) | (-1 << 4) | -1 = 0xFFFFFFFF, which sets CAN_EFF_FLAG,
CAN_RTR_FLAG and CAN_ERR_FLAG.

The bogus RTR bit skips the length check and the payload loop. Then
can327_feed_frame_to_netdev() delivers the frame. Since CAN_ERR_FLAG is
set, can_rcv_filter() in net/can/af_can.c routes it to error-frame
listeners as a fake bus error.

Would it make sense to reject negative hex_to_bin() results for the ID
nibbles too? Left-shifting a negative int is also undefined behaviour.

[ ... ]

> @@ -507,10 +512,12 @@ static int can327_parse_frame(struct can327 *elm, size_t len)
>  	}
>  
>  	/* Parse the data nibbles. */
> -	for (i = 0; i < frame->len; i++) {
> -		frame->data[i] =
> -			(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> -			(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> +	if (!(frame->can_id & CAN_RTR_FLAG)) {
> +		for (i = 0; i < frame->len; i++) {
> +			frame->data[i] =
> +				(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> +				(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> +		}
>  	}

The same pre-existing gap applies here. If a payload nibble position
holds a space, hex_to_bin() returns -1. The stored byte is then 0xFF
instead of the parse failing with -ENODATA. Should these nibbles be
validated too?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211134857.3855305-1-lee%40kernel.org

