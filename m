Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6F6606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JyQ/BJKN;
	dkim=pass (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=lKJfWsct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=62SYKoUwU7fFsfsvVBpUAgCvAhICEyBjBWq+sxyNQiA=; b=JyQ/BJKNFuvH9ecKUTr35WUgZU
	Cx2rFUwRn5uQAR/2apiStRT3kGTaqVfxgjuabRFZ749Avck4Z+EAXEqPHodDc4HGqJdHIqapUfKnB
	mNxnllolR/NZHD7TZFWCWJ7HkuPcwl0rkaMcO4XIwr2fkPsGEfnRVq+TqGyre3kbXtgwZkPQaGRcv
	q1WcAEW0gIqU6HSY8eNPlcX/VRuWm2xHCcu1gYSa2FlLn5OQduEWoqIyDj7/E43ImKe/mMbybZl68
	VfXl0r3swA0Q+duzML11oEewRaMIuSdYz6g+lqWX5R+fY6LTE+te4NXFxmxRZjWUuOGsmUz4oGkts
	3TkxOkgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah6b-00000007dMj-1tXs;
	Mon, 07 Dec 2026 22:22:45 +0000
Received: from mout-p-103.mailbox.org ([80.241.56.161])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah6U-00000007dJb-2pqn;
	Mon, 07 Dec 2026 22:22:40 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jjxRt2pFBzKmSh;
	Mon, 07 Dec 2026 23:22:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
	s=MBO0001; t=1796682154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=62SYKoUwU7fFsfsvVBpUAgCvAhICEyBjBWq+sxyNQiA=;
	b=lKJfWsct0Ghj1nBcYtd0gDzTvXurUZxAEg6+wbJ+2ZJdKAlrMLIYWmmfq69aN/oFpVdpI3
	W7sv3ane3zxnqbXB+nQyvEnV0o9X6NHdcAZJ4NS3xV2Q9+BLpIsMrDh9cYvxKIqCd/HBri
	IkDHlvLQnSwwoi8rCYuQFDVAWZFOv1jWG/zu5J+Bk4DaV+HDkD5wgpq6jAheYsUuRLuXZ6
	xI9BmvxKuSwblKDMsJIkdEzoF8p3FHbVvKyZtazmLyyXzxm5qCFCUlxfqJcBwaCZXHTMHs
	NnjPFXRoNAl7GGhN2vfaswaUxqGLKjrOmq9J9wVTL9JbzLKPjM1avr+XTJlgiw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>
Cc: Tim Surber <me@timsurber.de>,
	Heiko Stuebner <heiko@sntech.de>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Shreeya Patel <shreeya.patel@collabora.com>,
	Dingxian Wen <shawn.wen@rock-chips.com>,
	linux-media@vger.kernel.org,
	kernel@collabora.com,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] media: synopsys: hdmirx: Small fixes
Date: Mon,  7 Dec 2026 23:22:15 +0100
Message-ID: <20261207222223.863861-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jjxRt2pFBzKmSh
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_142238_964201_F7D73477 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Four small, independent fixes for the Synopsys HDMI RX driver. Tested
on a FriendlyElec CM3588 NAS (RK3588) with its HDMI TX cabled into the
receiver, comparing the driver with and without each fix. Reproducers,
with /dev/video0 as the receiver:

1. The DMA reset does nothing. Print the return value of
   reset_control_reset() in hdmirx_reset_dma(), then change the
   source's mode:

     -> -524 (-ENOTSUPP) on every call

2. VIDIOC_S_FMT accepts a format the signal does not have (v4l2-ctl
   only offers the enumerated format, so call the ioctl directly). With
   a 1920x1080 RGB source:

     python3 -c "import fcntl,struct
     f=open('/dev/video0','rb',buffering=0); b=bytearray(208)
     b[0:4]=struct.pack('I',9); fcntl.ioctl(f,0xc0d05604,b)  # G_FMT
     b[16:20]=b'NV12'; fcntl.ioctl(f,0xc0d05605,b)           # S_FMT
     print(bytes(b[16:20]), struct.unpack_from('I',b,28)[0])"
     -> b'NV12' 3110400, but the DMA writes 6220800 bytes per frame.
        Patched: b'BGR3' 6220800.

3. Formats with an hsync above 200 pixels never lock. With a source
   sending DMT 1920x1440@60 (hsync 208):

     v4l2-ctl -d0 --query-dv-timings
     -> VIDIOC_QUERY_DV_TIMINGS: failed: Numerical result out of range

4. VIDIOC_QUERY_DV_TIMINGS takes 7 to 10 ms, and blocks VIDIOC_QBUF and
   VIDIOC_DQBUF of a running stream for that time. With any source:

     strace -T -e trace=ioctl v4l2-ctl -d0 --query-dv-timings
     -> <0.0078> for VIDIOC_QUERY_DV_TIMINGS. Patched: <0.00003>.
     While streaming and polling it every 50 ms, the slowest
     VIDIOC_QBUF took 8.1 ms (patched: 0.5 ms).

Tim Surber (4):
  media: synopsys: hdmirx: Really reset the DMA
  media: synopsys: hdmirx: Only accept the pixel format of the signal
  media: synopsys: hdmirx: Accept hsync widths above 200 pixels
  media: synopsys: hdmirx: Don't sample the +5V pin in ioctls

 .../media/platform/synopsys/hdmirx/snps_hdmirx.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)


base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
-- 
2.55.0


