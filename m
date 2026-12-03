Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA9B606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=owBhCCEC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyZ/Pd0q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=seGvA9TcMyUIpDfQMFDJ4t0lNLAt7vKjYrs1NfM3/4U=; b=owBhCCECQzONFzH2NcTzBqQmaS
	c6CEuBLEbjGkp5uvDJ2vQT9aqh+dwjLusg7k0U/spPEuF9OJyYsA5HZ6LaRubKudGLAXo7RW4g3PK
	v3orBWZ1d+0uBVSKvUEl8cyTquIWF4NjTa2cTzuC6T36IjF93Qrvk1gxit/iu802VgAiV8+QahDiN
	VDVLxDdu5xjbW8cKkKc8p0keq9O9bIMyUEedtBHKk954NxqEjcYT4+/HbxRZF+NBbNl4o4ptyYJhv
	90NDz8vp3Kfnsym/Y4UVXDQDh1ng05aNI67/E1nAnH5igDyzhypsr97VlfMauZwiV8d/r1GegYchf
	eEUBEHmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rl-0000000EZVu-1eNb;
	Thu, 03 Dec 2026 12:24:49 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5ri-0000000EZSo-3q9R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:24:48 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38692f62b22so5293778eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 04:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300686; x=1796905486; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=seGvA9TcMyUIpDfQMFDJ4t0lNLAt7vKjYrs1NfM3/4U=;
        b=lyZ/Pd0qpsL9bqNgg9o47jhP+FGffCJikYkqlc7d9fKRExGXpYp9AKWg6GsqCf2oLb
         UY/BrO6NwXlT6NRfYqgVES41IJQWlDxquWQoo5Tk9cmjnCPEykV3+187oc1AEadAM8gv
         iHJ1nmRxa0A97ePDAcHJEzmWFPWERV1mn6TPNHKM9JKA5RxhV04MxuagTPxmSm1pSHXF
         2oVjiqUEBfSC6KL4099zBqtwcuYto4mcOB7loJ640902g+MVx3E/vq5XV/gIGZlYOVVL
         3L/mtSsUMDpaSdUBGJi3qHb3asxckhcgmdYfqHAdzxvPFVnYHzFJycqLdqBDYyOyrcVg
         q0nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300686; x=1796905486;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seGvA9TcMyUIpDfQMFDJ4t0lNLAt7vKjYrs1NfM3/4U=;
        b=nLaVvN9S+6kIEWjWBdzxuPjNdZS47wMyvyVbusAucMNDjRkglCUI4lMfC7HAWsnnFf
         hqhW7EkzvPlnfEUhRs/X+PteXQl/t0dxUw6JP6vS3a/O9Oao2XXaBUGN5+EjvSTBBZtQ
         mb8g/r2ia2IfNJsB4geq4kifn6ea+W3uRoJ1YmCKGD6U01UKgUug6jrZnojBl/YDlgUF
         z4cnT1RxJ+1H6vl2iyDfjNTio2FgLPj/2Q2Kd/s/O4MbDe4PZdL8hiUBNN8VP+Rh5q1g
         6p2rWSVU1niPCOxMqejCh0AHi3Ni90DdOrhJA8wVtzP8VexFT1E6BbJw0obRryimXE7q
         oOTg==
X-Forwarded-Encrypted: i=1; AL+hErGauRe+R/f9Mqkf8/yauNqJkNpvSgNHvvN9MjigykQmaVB4DxP2psLILD7lX2RXh15diUfnY1LVogYaKLbvTwu2@lists.infradead.org
X-Gm-Message-State: APuU4Z/0UTU6RT6RAjckzqyaG1zicLhLLDf9UaKsdLQaFP2lK/Oo1sl7
	USX09hvaM2W92PULF7N4oEsFZapRckw10Qpoh20qA1MX/Y3pV9CxmnIx
X-Gm-Gg: AZFdTZdOZfTkHaLXH5k+975/TtNbX/Dx+n23S2PfgPsETQmKkt8xXdgwMr1jr/5yI0r
	fD3YxB/09tlUwARm1aJ36w7oHll5EZX0juEcKRv+/4YRW/jQNX4j0Ion1AfIqI2rbM3DC6doHsB
	d2d6Tr6Sfr+hqXY1PumcU9gnwMRFbExmx9QCHgNABZDX61B1afZbn6eI6KjihuV7MZWmAFvSYZ2
	EuWusML0A7G/Q0S1m1NHp3H5XjVwv/JyCj4N/ncNIu/d3q188iLkyEEW9kYKgJKcO9oxnYHPiVQ
	Jfj5NvsH63LHaj5XYL6QOyGmqYbdL86JQTjNqjWOpun4Q6p8fniiICCqTjlpcn2qqLDAvz0h92t
	TH+E6Ije5/3lxYqGFzayEywH3Ie8RQfmenvUoRifAsqfWV+qEdl8/ZoUqH2Mp6T7aASnEKvcvjd
	ypF0idCYBlYXr9L7s5ODbwxK2LZRCHlh7JhK+Aw7vBhr5ygNbKkR7bf5BH05PKl/4/NuaRBJuEg
	nLvTKco/NcXQHUNmpDb31fFWBvvz6yrY2/ficUvJ+zarYz1nNCVcp/vYkVymks8BNuMhx0/AuYA
	cZiRiJCHFfzS2NTZgMhoRWhYKqJFPLh/xCmz8T5x3Fyx3e/49s9Axwn8PryDUb/5ATKL6t+w97I
	=
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr44427406eec.9.1796300685606;
        Thu, 03 Dec 2026 04:24:45 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm108777099eec.25.2026.12.03.04.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:24:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 0/2] nvmem: rockchip-otp: Add support for the RV1106
Date: Thu,  3 Dec 2026 12:24:10 +0000
Message-ID: <20261203122416.682071-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_042446_959577_2041F601 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RV1106, and the RV1103 which shares its blocks, has the RK3568's
OTP controller behind six clocks and six resets. These two patches add
the compatible to the binding and its data to the driver; the device
tree node can come with the RV1106/RV1103 dtsi, which is under review
(Simon Glass's series).

Tested on a Luckfox Pico Plus (RV1103) on 7.3.7 with an out-of-tree
RV1103 device tree that has the node as in the binding: the OTP's 0x80
bytes read the same as with the vendor's clock and reset names, the
board's dtb validates against the binding, and dt_binding_check passes.

The driver data matches Rockchip's own driver for the RV1106 (size,
read routine, clocks); Ondrej Jirman's port of it to 6.x was the start.
Written with the help of an AI assistant (Claude), as each patch's
Assisted-by says: the binding's rules and the commit messages, from our
out-of-tree patch; reviewed, built and tested on the board by me.

Weihong Guan (2):
  dt-bindings: nvmem: rockchip,otp: Add RV1106
  nvmem: rockchip-otp: Add support for RV1106

 .../bindings/nvmem/rockchip,otp.yaml          | 38 +++++++++++++++++--
 drivers/nvmem/rockchip-otp.c                  | 16 ++++++++
 2 files changed, 50 insertions(+), 4 deletions(-)


base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.47.3


