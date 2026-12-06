Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5810E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E9Cq9jq3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRWDLhKM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mB6GhJHGOYOKNvUA/VynEWph9CTeDYJXMsZCaGC/kGE=; b=E9Cq9jq3uhfR/A
	E/I0d3A90lkIzABFywh8YT88CXKqUjWKVjDGRNckI9uyiRJpXygsgjwWs2wN9HsLDLZFxnLHnNqp3
	/96djDV71vPu/afmX+BZgcFjmUEo2TJ+DEiTe/7J/xrADsr3Lf8VowALOIBs9uAQkXk23wDiJ4uZY
	FQjnseni1hXBYlt98JQqM3UXwyY9/wz6+R+iEpIDdJUZXw+mlfCZQYscveHHfbsJeL7XcWg7FTo7D
	Yywghz2kQ3H+i/0oh6HKyfAqmjzQDqg57VURYsMoU8p85/HfwcVFUWbhI9u5Z73qRQYIV4E4Sk9jg
	RTRMq3W+tYniX+6+8KuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYv-00000003pEG-0oXl;
	Sun, 06 Dec 2026 16:58:09 +0000
Received: from mail-wr1-f42.google.com ([209.85.221.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYr-00000003p9e-1nct
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:58:06 +0000
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so1749891f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576283; x=1797181083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mB6GhJHGOYOKNvUA/VynEWph9CTeDYJXMsZCaGC/kGE=;
        b=kRWDLhKMid6MwmdQGDEdeBTV7R4RVhd0a2ZMG163iCNfHLimP0xMSe5t2l1deYPMoo
         +Ta8xJs3ho75HyqNhWVXMquBjF6zK7EK8zVssNTAQDWWEGoiwYvWdVxgcWVXb5zN6e/C
         GO1NMKDlZfOphVIG5kz6gfarsMAJc7GgjTACuD71tqyK8ifXnHTR5zLvWy2iS3V98BCt
         S0+Xw39IMp0B02yRiDyQfJhJK2jXokPoCUB2kLZwpdl5RkSeHiWby0kBSNVo3SoBCHNE
         X4/6XiIYptkg8C7+0a15OV7wzPUreluiFMbhlG39YXLGDei5q58x5E4Z5Lg3R6kKnZAC
         jRIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576283; x=1797181083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mB6GhJHGOYOKNvUA/VynEWph9CTeDYJXMsZCaGC/kGE=;
        b=Y6G9w0inorz75VkTamHfT5Yckarxu4vLk8C4lGtU4MRPxyti96JY3FLy4r0MeDeY9h
         uXu8/kkGonEw/C5rYu11dTuJ4hY9rGm3l72ePL5NQ3GpWSUZFo7Q+je4RgmLUsohCA9H
         TsEbfttbk9nOVI/IWOfaMPv0a/aW2HnFsPrNzYICe/JrbQLi7BsIQaFqCvD7oPtpk4Vo
         E4Mg2wBORQSo9sUStvX8uGCwxXxcbwNauHBaPx4Cft02f36RiPcsh8vABPTEjP+Fm5s5
         y6zmmnZ1dMdsEdghbce5ktxlNK+rDZkmEWFfhhHlXBF+zEUeBu65gn4hsJJUnmgFbWd6
         dDTg==
X-Forwarded-Encrypted: i=1; AL+hErFnqgWYLGty7XDP9KaadOO3AeSW8uCyxug5oamGIr489XT4R8oh/MGs8HzaZkt+IdRsKWHgJ+X1Mt5+fESN2IGe@lists.infradead.org
X-Gm-Message-State: APuU4Z9ywEXaZbIILrUkswxbcedRcz/zStS/SoEhCVEja8DkYxSvpHW6
	DCtUnF13HXHnwFaTrYgRFwRdn0X+7MhVbaqQLG/qQofd8EA75L0S0kSW
X-Gm-Gg: AZFdTZdXNHDVfYbQFUT/LeOO/cQM8e6EvegfFSjO7OaTs4R6MvH7XhwTrsjaaprqLWv
	5kGRxcaFlPhC2gfTQuFKGW6z52U9G9qF1VJUtR5sF0TBwji+YHPe+LFoZoK1FDRXiVmX1g8YaZh
	Wgt+NMn8mS08TDG18VeFKv+HdNWAPtU8HLn97+8fRMhLByq29xcqnIScivTo29v6GkLZldXfL7z
	y47MWlkpVQv/D2AONzuqYqfuysyN4wzxYNP2kH5pKSr1Zc0aZU4Hftb8t0UXdRbxib+Wet8s3Ld
	sVJtdCRzZITDZzGORGb9YZNP/ZXAv+zc3fJFA4Dnmz6fawSpMEC0Q/d2bzp0e+2/u7rEjyOhf7N
	bREvZwr1uqMcXQHNtOtQOcGdUWqVmbEputAneeFrI5KxXFqBLuHAfETM91d+FCdh67oWd1BGcsX
	VUMkWGxUerHCdp1YteI3hKFiBkBUKwAz5J27o9UCAEWZHhFlDNRF19sHBC7wAuolfS4pXZEYKp/
	WOizRuk5mGMIc9pRbr/bRdHMVfXENXEf20QL8dq+9hpsRBMJ3TLn2PpiUQCLhDNZdwUDX4EZliw
	SPYHlCnsqLMOKQTE1Ggpqc9ZpTy8zNMrLoo2YPAzXKzO4WFg
X-Received: by 2002:a05:600c:4595:b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bbeb8ce499mr162865885e9.6.1796576282932;
        Sun, 06 Dec 2026 08:58:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm18851463f8f.58.2026.12.06.08.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:58:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 2/2] net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:58 +0100
Message-ID: <20261206165800.71217-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSXCj2UjN9m0niGiaYmqKp=yFHjxi12X54fMnW-yhk-6yQ@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-3-wafgo01@gmail.com> <CABOQOSXCj2UjN9m0niGiaYmqKp=yFHjxi12X54fMnW-yhk-6yQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_085805_494807_E0B7A80F 
X-CRM114-Status: GOOD (  31.52  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie,

thanks a lot for the detailed review. All of this goes
into v2 if not written otherwise.

On Sun, 6 Dec 2026 at 15:57, Jie Feng <hjf3108@gmail.com> wrote:
> > +#define  RXCHK_BIT19                   BIT(19)
> The vendor driver defines this as LLCSNAP_HDR_ERR_ACT, bit 20 as
> PPPOE_HDR_ERR_ACT. Better to give the bits a name instead of an opaque
> "BIT19"

Done, both have names now.

> > +#define  RDMA_RING_CFG                 BIT(1)
> > +#define  RDMA_BIT2                     BIT(2)
> RING_CFG is a two-bit field (bits 2:1), so GENMASK(2, 1) with
> FIELD_PREP() might be better for this.

Done.

> > +#define RSB_FLAGS_OFFSET               0x0e
> > +#define  RSB_FLAG_ERROR                        BIT(0)
> On my side the first word RSB is a copy of the descriptor status word.
> Can you check if this is correct?

I think you are right, it looks like rx_status_len in struct bcm_rsb of
bcmsysport. The flag at 0x0e was my guess from the vendor binary. I will
check it on the hardware and take the error, SOP and EOP bits from the
first word.

> The upper half of RDMA_PINDEX counts frames that found no free buffer.
> It report its delta as rx_missed_errors.

Done.

> A frame longer than UMAC_MAX_FRAME_LEN is truncated length and
> delivered with a good status, so this check does not catch it. A
> possible fix would be to program UMAC_MAX_FRAME_LEN from the MTU and
> check SOP or EOP for a frame longer than the buffer.

UMAC_MAX_FRAME_LEN is set from the MTU now. I also forgot the FCS there,
this is fixed too. The SOP/EOP check comes with the RSB change above.

> RSB_LEN < NET_SKB_PAD, would more headroom be needed so the networking
> stack does not need to reallocate along the way, such as during
> forwarding?

Yes, the buffer has NET_SKB_PAD headroom now.

> sysport_writel() is writel_relaxed(), which is not ordered against
> normal memory accesses, so the refilled descriptors may not be visible
> before the doorbell. writel() here might be better here, then you
> won't need dma_wmb()

Done, writel() without dma_wmb().

> This can race with sysport_xmit(), which reads tx_cons and stops the
> queue under tx_lock, which isn't taken here. The
> netif_txq_maybe_stop() and netif_txq_completed_wake() helpers might be
> better for this

Done, I use the helpers and the tx_lock is gone.

> napi_complete_done() must not be called with a budget of 0. See napi.rst
> Try `if (budget && napi_complete_done(...))`

Will do.

> The TDMA stalls while a received pause frame is in effect. The wait
> then can be exceeded, and the teardown done before all the TX frames
> in flight are drained.
>
> A UniMAC reset pulse with TX/RX disabled ends the pause, and the queue
> then drains.

Thanks, I did not know this. The stop path does the UniMAC reset pulse
now before it waits for the TDMA.

> Do you need to clear bit 20 (PPPOE_HDR_ERR_ACT) here also?

Yes, both are cleared now.

> Magic number 0x00a00020 here, if you can find out the meaning of ths
> bits, please use the names. Same with the other magic numbers in the
> code.
> This seems to be related to coalescing, so you might consider adding
> support for ethtool -C get/set_coalesce in a future patch or in v2.

I will name the fields where I can find the meaning. ethtool -C I would
like to do in a follow-up patch, when the basic driver is in.

> Does this need .ndo_set_rx_mode?

Added. For now it handles only IFF_PROMISC, the multicast filter (MDF)
comes later.

> ether_setup() already fills in these.

Removed.

> Printing out the rev using TOPCTRL_REV_CNTL might also be useful.

Done.

Thanks,
Wadim

