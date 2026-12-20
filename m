Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD944606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 03:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a5cA8NeQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+KQUgzu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2ZWmwVh2Yjt3kPyy1LW2MRF616FzUz1XSEeNLtfYcfk=; b=a5cA8NeQGJvtlnFxA+ZnYtJSth
	dYzfGKNk4dY4sFjc3hzSY26+vTYcQMfoepPcl7L8e5g/PtVC8K8MMPo4MmTPjpMqmp/Tns7/xykYp
	pYztX+X/1CanD7GhnrCjWRvaquWJyMpOPZlB6vTt95mk18TW1KRb9VWd7wxXeM5yf1Hun+pRrvNKN
	8Ndo79A4/1GmUCbmkzogQLki/lJ/Wd9k5PMuIFYOKK27sjiAhSMYE490i7WfpZgJaPL3Sn0picSRh
	fY4U6NLsilEcMkMero/T0C1FE/fGZtnWNjl/Hby2V+NzGkPCJSFUYKjg75e8YtIICDeAtW5P8e8V4
	R+zL5+RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7sq-00000005fbd-2X52;
	Sun, 20 Dec 2026 03:46:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7so-00000005fb8-1RLg;
	Sun, 20 Dec 2026 03:46:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50D1241687;
	Sun, 20 Dec 2026 03:46:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738409;
	b=CVF7lQ5ZLYJyEmQF3+TAZ64Z11yhPRpWTqGMvydiYPX+lcbvZXUwSi/HK6U1Sw1ZySeY
	 EPH1AXhANWCYEjbafCko7vSbLn/J4/Ce7bRR19Fd7829t1cp5wYmMBoD9xiVxAlft+G+o
	 vVy+gQr/sJhStxAt0xXEvJH6qKTFOGWuaDrpmeTo7YEB6ynFLS/S27mI0LP/vv+mqMMhT
	 8ZFH/yDNhGanSKPhYRrMBUITyMX23BXiW6+rEQAv0y6WxoswV70NhcNwmzsSv+TTM15PW
	 zf3B/RB1O1dz/Kn7OvV57GGpK07V5cKDX+3lBn3IJPB6kQkkoe8Njsq2zwJenzJDd0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738409;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2ZWmwVh2Yjt3kPyy1LW2MRF616FzUz1XSEeNLtfYcfk=;
	b=G1GHLE6N8UnPbjrpsoxO71L5IjQngejPZXil1sBne/wJWegkE9IQEn/syULpkbf+t/xg
	 JY8IGRMmkPW/913d/jg+QHPYGR1orZw+FoyZg3hTs2s2R5dswUwTHq/w3Q86S6a+3C4ol
	 7Uvf8Ne8faIoIjFZltxTytchnKRvdeOgiVYDiUxMaUt+EO4zE2c3X7PlEBsi83wM5kyqa
	 rZrA+2qFfuhKMqexVMOfI8d17rDWYD4lTFbze+KOexuE5vLRgN/xbAIxOCqnZxEBXwIH0
	 Xg7awQdUdpvLiAxmxMoE4EjKM8CSsjb7hLuV1Wy7vuJI/Aa0tlK8XNCHNWr8FEuymLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6B5D1F000D9;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738409;
	bh=2ZWmwVh2Yjt3kPyy1LW2MRF616FzUz1XSEeNLtfYcfk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S+KQUgzuhlDEtRNBc4bWlBTB3dDlXHmtTAAaITDjx5bWLJxYovhRvek6jrc5s8Hba
	 up35MmqfgJ6zonF1r32qyaWibMCdOUDiV+SqrtSrpHBNKonvbJmQQBUB3Fm+OHSwYU
	 jcNbclzp1YQ7bPN9ZV6pEuOPw2sIFipdLKAWnIOeoFyZ9B6uixeJ8/CakdVhfL4Ujf
	 lqz3aUDTDAIqRI8yjen0zLOiklXxFBi99IoWH5u8CtHGBiWZ5Esgq046Yxv9zEF5QB
	 3b16f3pkyGZk4/rZgKfjL/Ukm5pdDWKoun/IwXanlKb75rPWOwxBwsyK2BOkOLmdtr
	 K4arbULDCtppg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0387F55ADE;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Subject: [PATCH v2 0/2] gpio: rockchip: Add RK3572 support
Date: Sun, 20 Dec 2026 03:45:09 +0000
Message-Id: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrB0wozXFq0gX+Rl1LBhJ2iKId
 zfa5bd4b4fEUThBV+wQ+SdJwpJBZQFuMsvIKD4bqKJWkXqi8R5tMNFjeNcPTehwXCUgYWPJDrr
 WShuC3K+RB9nud//6O33tzO5zDeE4TiXb2599AAAA
X-Change-ID: 20261218-add-board-ok3572-c-gpio-2-4b2bf73717a2
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797738406; l=1931;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=6DMv3Mkkv8s+pzN3yUCw7bl4W0SlPZi3RemDkhAVM2Q=;
 b=pLb/3MNG1hfzdJsL6IfOyp2lhtsh320FkWAR14ncvanMNE2xtSglpHSEHSF47O3/vwmczyU0L
 MMx/Y3AGQxyDbNPNDdyGGBFuC7deqsJ68n/a/vW4J6jO9ng4CcEQViO
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is one of the subsystem submissions for RK3572 support.

This series adds support for the GPIO V2.7 controller on RK3572.
It uses the hardware version ID to select the debounce divider
calculation and supports interrupts routed to the primary IRQ
(group 0).

The GPIO binding [1] is in gpio/for-next. The RK3572 pinctrl
driver [2] is in the pinctrl tree.

GPIO testing was performed on the OK3572-C with Linux 7.4-rc7.

Passed functionality:

- All five GPIO banks probe successfully.
- GPIO0_B4 generates interrupts on both edges through the primary IRQ.

Parts of this series are derived from the Forlinx OK3572-C BSP Alpha1.
Thanks to Forlinx for their support.

Thanks also to Rockchip's David Wu, Elaine Zhang, Finley Xiao, Frank
Wang, William Wu, and Ye Zhang for providing the driver source files.

[1] https://lore.kernel.org/all/20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com/
[2] https://lore.kernel.org/all/20261022-add-board-ok3572-c-v1-8-0b0fd85a31ee@qq.com/

---
Changes in v2:
- Split GPIO support out of the original RK3572 series and move
  the shared bank structure change to a separate patch.
- Drop firmware queries and multiple parent IRQ support.
- Select the debounce calculation by hardware version ID and use
  64-bit division for the maximum interval.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com

---
Raw dmesg: see the v1 cover letter.

---
Cunhao Lu (2):
      pinctrl: rockchip: Add GPIO version ID to bank data
      gpio: rockchip: Add RK3572 support

 drivers/gpio/gpio-rockchip.c       | 24 +++++++++++++++++-------
 drivers/pinctrl/pinctrl-rockchip.h |  2 ++
 2 files changed, 19 insertions(+), 7 deletions(-)
---
base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
change-id: 20261218-add-board-ok3572-c-gpio-2-4b2bf73717a2

Best regards,
--  
Cunhao Lu <1579567540@qq.com>



