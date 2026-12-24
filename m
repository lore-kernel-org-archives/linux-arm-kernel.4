Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8117B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tKtS95kO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZMBGOfn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MZgHMorfbC22AUI2fnLcsbkH7iQLnFyhiFVaMF4xzT0=; b=tKtS95kOj4TmphQs9jp2H5BmPL
	3dUne/cphj+4Un9May3oxbWVSeTo9CNVI/0pmeLzo/D4ixDFzg6eI9eI5jYX2nS9W8+aIwdmU7V4j
	UpOSn6KMSVgIeVypQc6SmwZxxNeT5dpXQ2/VQU/nXznmnt+jHMVFIEQTmiJuajTm7Gczd6cz0yPv7
	vjf5KXUC1I7G8bpV3wxucM8qgX6RB0ZOxj2fFLr632pLf0BqKA+nICOqpPe4xSAnMy6O6B5RgAnRO
	l3hUsl8jMHDK65boWhjPsDc/PbvBg2xheKH93dDXD7PL8p7YhvRK9S4LANsPT3Z74CYIgY4D4d/LZ
	cpxyZLeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnG5-0000000Famh-3eau;
	Thu, 24 Dec 2026 18:09:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnG4-0000000Famb-0swG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:09:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5C97F609F5;
	Thu, 24 Dec 2026 18:09:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2571F000DA;
	Thu, 24 Dec 2026 18:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135783;
	bh=MZgHMorfbC22AUI2fnLcsbkH7iQLnFyhiFVaMF4xzT0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PZMBGOfnhkahN/Eu4etJnFaPoWSPoWD8dvUoJ7NMG+BPdlOyJAsSTMZYAdJwux49V
	 GnzUrGqI+dZYFFAtxQmG3Q8av8hh3WWrQHzrjf0S9iEBHtNebmbhPTCqHN0BRqfICR
	 L+ft3OCZhCjA2Tq3yQVlCo9qJRWCE9hmW3saH4CrRLLwa4PHtnDjHGC4fnM3nQsvu5
	 4NNYtzukVZ5jwT5TC3AfmRdFkli0kFnFMcJMuhEfn0SfvP/LUUr3g3UWz1APfF8Zyf
	 7eP8RxTcjVvBUH2zQ6PyyJlfIz4oYEPXfrvRTGsHYpV/iU52lPynmnXX0JMXAlC5Sk
	 +WAKzU0uzOTCw==
Date: Thu, 24 Dec 2026 19:09:39 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: siddarth@nexthop.ai
Cc: Michal Simek <michal.simek@amd.com>, 
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] i2c: xiic: don't fail a read whose data is already in
 the RX FIFO
Message-ID: <ay1fzk3dZKRPTqN7@zenone.zhora.eu>
References: <20261005-i2c-xiic-rx-fifo-v1-1-0177ac5f72d7@nexthop.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261005-i2c-xiic-rx-fifo-v1-1-0177ac5f72d7@nexthop.ai>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Siddarth,

On Mon, Oct 05, 2026 at 06:50:57PM +0000, Siddarth Chilukuri via B4 Relay wrote:
> From: Siddarth Chilukuri <siddarth@nexthop.ai>
> 
> When the controller is the master receiver, TX_ERROR is set once the
> core has NACKed the last byte ("transmit complete" in PG090). We have
> seen xiic_process() run with TX_ERROR set but RX_FULL not yet set,
> while the RX FIFO already holds all of the remaining bytes of the
> message.
> 
> xiic_process() treats TX_ERROR without RX_FULL as an error, so in this
> case it reinitializes the core, the data in the FIFO is lost, and the
> read returns -EIO even though it finished on the bus. The next read on
> the same adapter can also return stale data without reporting an error.
> 
> Fix this by checking the RX FIFO in the error path. If the message is
> a read, there was no arbitration loss, and the FIFO has all of the
> remaining bytes, handle it the same way as RX_FULL and complete the
> message. Since IISR is toggle-on-write, only clear RX_FULL if it was
> actually set.
> 
> We found this on a system with several AXI IIC controllers in one PCIe
> FPGA that share an interrupt. It only happens when at least two
> controllers are busy at the same time. With 12 QSFP-DD modules being
> read in parallel for 480 seconds, the failures went from 2083 -EIO and
> 1158 reads with wrong data (out of 11.2M reads) to none.
> 
> Fixes: e1d5b6598cdc ("i2c: Add support for Xilinx XPS IIC Bus Interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Siddarth Chilukuri <siddarth@nexthop.ai>

pushed to i2c/i2c.

Thanks,
Andi

