Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FD6606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WeTKb++4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGK/P6AO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kr3Tud2w8eB1mYhg+6j3l7VAhHFOkDPrNahbI4f3J+E=; b=WeTKb++4+pDcWck2RE2oQHZtkd
	kGXj5O/Dvym8bfVKC3mPEk3VR7TBQP9Evn2ezkALqXqSaqUDU9wbTWHdotCpzSR9fNI7M05VBkm1b
	mzLquplPipv/B0pA0X/HNSt62ewMEQry92C7xNQWz+YVcIBMkm9gHg4vcVJn6zJmqO1L9GsKm18H4
	4MiTYzhY4Lh0wEHBMQ8R4UpLfVS0qCwyuZOr5MS3qnZdGbCrip53Hkh9gU/0WIXPpOfPHz8lL8SKS
	IFDUpLpqt93x8RgFjj8lrraqx/FqkiHQkZvr33TNsbj6xD2DxQsE/o3YvpmgFHstaQfxY8+x7ElnB
	MigN38dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGI-00000006Drn-0gHl;
	Mon, 14 Dec 2026 05:06:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGG-00000006DnF-1OK7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:06:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C34A660CFD;
	Mon, 14 Dec 2026 05:06:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224767;
	b=jYB9TUHQ7RL6JKlF7TmqCBzESlm0CMrUHl7v+TvJIFC5R3Qpp11yC3p718hpoDJb3pNT
	 j+TPRBipQCipixQAesBN4dbhXZVz84l2qCTDXGWaXH4Go8PqXU/MA8YB/BhfatkFclBv1
	 gIQZUG3ry5NQN9u1yv5INoiqfazfy8KXjbwIMjY/U3Ma0ppoq+NuZK5lfG48kY0sDTeDu
	 692EWO2QkGACJJ5D7ly0ils+7YlDUo+Z89kcsO0WT43xU6ob4YR0EkKz1oXm2Q3pm1Xtx
	 ehingfEsY32Fc+n7SCkTykzWtao2dXSIQ18Qzkh2xa98hhbkLS2xeab/p3dKDtz/0UQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224767;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kr3Tud2w8eB1mYhg+6j3l7VAhHFOkDPrNahbI4f3J+E=;
	b=Wl1Ts44kRO+lTupzBMO6zyjHfsPw/g4T4DSPduCO8+Qo87U2yfVqqCzjd/NriKTdDrm3
	 txKaCVrAhE37Uo/mc/SUFZiDPLtTe/O5oS/eoJPTYOEgdUKaMETDT1DQ340AsdUryVLFH
	 DB/ExXNaQyq/FB8zNmbXERY4A9AxZhoJNl7r5S/caAugQaxjBojMG/bV7EUGQTp8aNFly
	 lGk8308tFKsyu++bxJdHT+3DIhTcRXs/CE/fr2nmuF2XVzXgFoRSO5azkOJYgaV+QuiSh
	 N4m+ELtbvqLUJT2Kijoe+a1E2kX+ulXw/y/XuuVcdCA8qgmYAzIh01muXTLDwEKJJLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FDD11F01D7F;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224767;
	bh=kr3Tud2w8eB1mYhg+6j3l7VAhHFOkDPrNahbI4f3J+E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AGK/P6AO3poWRcPhp4w8psjHG+eAgvjNx4+VkXLB8CStR+QH3TXU0nH4eaCYq9Z6e
	 Nokwqe7wwOKUQvpd5aH1trmH5eRUHCZdFJpX1+z47ye0Y59qwjAGIIDEzUlmtSh0bN
	 1eEeRVZazthNxTLuePGRXPXKaPee4o7IH7QLtRgaw5azkqoKf4h9NsHt1X5BP9sIZQ
	 QP37uTlvjf9kglizu5kwVwKXheGZeak9Vi+1kUmyRpKDXx1F/0f8o+m1/IISJdn0yY
	 0vL6KBjCxv6nDkk81eh9KLb4B07JwWGN0/gBzkYcW9srN7s6SWdHSvRMgLRWrze6U6
	 0qtc19YjhKLTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18ADC53945;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v4 0/3] hwrng: Add Cortina Systems CS7542 TRNG support
Date: Mon, 14 Dec 2026 08:06:03 +0300
Message-Id: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNQQ6CMBQE0KuYrq3p/61IXXkP44KWD9QImBYJx
 nB3C5pINC4nmTfzYIG8o8D2qwfz1Lvg2iYGtV4xW2VNSdzlMTMUmACg5EZxG3ZbhbzzTckhA6M
 LsLnUyCK6eircMA8eT68cbuZMtptWpkblQtf6+/zYw9T7O94DF1xjrovCEm0lHMo6c5eNbWs2j
 fe45OqHY+QCNGq5M0oZ+ubyw1Ho2Q7D28po42WapkQJ5WJpx3F8Ah08v6M5AQAA
X-Change-ID: 20261123-b4-cs7542-trng-1a1b9f1cd392
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224764; l=2112;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=hJwmsYJO1JKIFRJMjOECQZ+ryKBDFKAaX5qo+ne03kk=;
 b=TxFr9+gfa077HOo1GtDB3k8VdMZM8lhwN/C92F9pbMSopEdmh+UKxXU/WMAhzL9n45w4JrZu/
 BVJRBRPQGILDSZRrTdR80NjTftcVzcNn7hlbYpL+0XK7Su6YI7Vx7Qe
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the binding and driver for the hardware random
number generator on the Cortina CS7542 A1. The series applies independently
of the CS75xx platform and clock patches. The board DT must provide
a phandle to the global syscon for the driver to probe.

Changes since v3
- Finish any outstanding GEN_NEW before requesting a reseed.
- Keep an unfinished reseed pending for the next operation.
- Sleep between polls on blocking reads. For nonblocking reads,
  check the status once and retain the request if it is still busy.
- Move the MAINTAINERS entry under Cortina Systems to avoid a
  conflict with the new ARM platform entry.
- Add module authorship and rebase on v7.4-rc7.

I built the ARM driver on v7.4-rc7. On an earlier build I tested 64
transitions from a busy GEN_NEW request through initialization to
subsequent reads on the Almond+. I also read from /dev/hwrng.
The reseed timeout was tested with a register model.

I tested this driver in a v7.4-rc6 RAM boot on the Almond+ with the
local board DT. In 64 iterations, a nonblocking read of /dev/hwrng
returned EAGAIN and the following blocking read returned all 64
requested bytes. This exercise covered the userspace read path.

OpenAI Codex assisted with the changes and tests.

Previous revision: https://lore.kernel.org/all/20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: rng: Add Cortina Systems CS7542 TRNG
      hwrng: Add Cortina Systems CS7542 TRNG driver
      MAINTAINERS: Add Cortina Systems CS7542 TRNG support

 .../bindings/rng/cortina,cs7542-trng.yaml          |  43 +++++
 MAINTAINERS                                        |   7 +
 drivers/char/hw_random/Kconfig                     |  11 ++
 drivers/char/hw_random/Makefile                    |   1 +
 drivers/char/hw_random/cs75xx-trng.c               | 200 +++++++++++++++++++++
 5 files changed, 262 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261123-b4-cs7542-trng-1a1b9f1cd392

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



