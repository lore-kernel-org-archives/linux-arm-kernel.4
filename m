Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94B2606A684
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XEgPuXao;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQO9zNRc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=; b=XEgPuXaoFpXo25ZM+vkxIhR3RB
	ffIXM+8naVfp3llsPxVzDdpoI9qOsba5o1vaiXMUJTfN7FIC4p2Eta8XO9AeG+8wjlijksj2m1A75
	UtvFZ4uNUoWeRXBGPExxLfwgxX9xNKU8fXXyOTjd4qWxhQuA/JjLkhVRydPpc/iMqfudl9Cwwvthp
	FqvUVEC1SxcTAaqxBWgZcsuboZ4pdXYcs3vl8cfGPqAMVwLY7BSVMMFdCtJMyaGrD3kLudQ2KuGXK
	iwNdtMANXb0rZXbGS2Of3NYXD7DbyF+M57oViuEz8RJCKYG0Ge4ZQlIZrupETiyTwYdknWs6zCphf
	DV9qBQ+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWc-00000001bTu-2SW2;
	Fri, 01 Jan 2027 15:26:38 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWZ-00000001bTF-2RE4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:37 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10417446eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 07:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817194; x=1799421994; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
        b=pQO9zNRcD/GaVrHxr4Nu62wTg5xG5obGhoWFDv/QQtQhTPl84rnQdFnfrkNjWI3B6z
         0CXw36FtwgLovfP+54xKs3ab0T71pwkSUtVroo7hhcWpMeWITULbqywwPIvlS5ceCF60
         XBUtNyELTIAZh4ged+lOkqwriVrtilH1HefNij5gKRvHgBrOZosTBdCo+v+pUXI8pus/
         n4Fj/r2lcnSj5eCEeaeNq+Q7aSQty9hYZOYujgFwYT6bKp+z28LatxjOZqxpnGh7Ooph
         3oetVeCRJ2aEqadkq1BTFJ6hGnC9+S+RsiYZ2g1L37eJ8AvO1RgoD48OarIUSo+JwaX+
         9MEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817194; x=1799421994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
        b=ObSCMaiS2UmQI6rTPTcsy12acuiLV6089EpEqTunfdMwSx7eziev1UekyB3K62A7Iu
         PFfDAIOEAoyf1HYXU7kUVtn1kKjXXevRtjrIUdIr39YdkXdhmV8IaFebdawzOn6z1HPC
         4E+3cXDYbHCp6EKGE4YZRL+Ow++ycJ3qqoGaYcJrCMUwMKc8djJezL6P0XZB2aaITl+H
         glTZUuEh5mG9iq+RpDgZNEzb6jqomdXfTOM2QcfPg3d4U8kbqN9n54tLdr5shf4Kc5HS
         J1l91pzDykE/JH5EYNbbPn3mLSMqb1y5CwZxVSqG88uPDGA2to5QQ3oIIlzlPmSpGoWK
         WimQ==
X-Forwarded-Encrypted: i=1; AL+hErEe780/GZDR4C0y3ed0jqpwKpY7PtUJ1vDIjmdz51oJgLN3LiWUsnD+Red+5dU+wnjc5rkyb9odImB+HF6RzoP/@lists.infradead.org
X-Gm-Message-State: AB4q+uGUcUFJ6Kt9xpOqEkPpEeXAGvaj25uqJJnxTtIaRYznmNMb9LVI
	EU8Hyv8AwzI052tY1ElsGmDHbCqFQzlwL0p6S7O+cBRdLvXYddMlr5Vm
X-Gm-Gg: AZFdTZfL2c3mezvuvmjHFwiP9kctSbu9n3CzxXSIik+8+kQIaI7VbPNc5taSCsFOESJ
	N/HpRLuileHTbxHERBqhaH0KnqeTTE5mNwgpJrzh3qwQucmUqPDymECPrl63dIjgSlJ2PnzSC3S
	Hi6j0lKKOondnFJEXxZJoO4fUuc9yqSEVmEVaBrDmraM5lKNEZsvtbliqKmzuFnZz9By4CNKsSP
	otvUjlAmTcAtkuQ2cT9Yku12zlf61KBE6rWO87vyUEES0SWza1nqMcjZ+44xDXUopAoeK7CkG3g
	qsNtdVcr8W4yQfUdsAaGZPrXHiVv24BoSGUkdQCGTvsn6jQxT/xjS0cgvA47f87yngKpFqQYsCp
	iFJ03qqWbFwc0A7IFUiu3lXluv5xIhHDiR0Lz2Vnhjrb42BcUWrlT1HaMbmLmrRh87w7sD8nObZ
	GR21EDYvtrnCMDnK/0jKuDDsQwZc0to51+HQFaDiBIIftmhmWcU8L1rD26j++zmyeUOPeIxuUnu
	391Rfmmf6IeV6XVURHfVoNjEcd02XlAwOT+r++FKIqIkawRex7MiqFS6AMQFXi5Vh+aHj3vCfJu
	7w4J1kTivdkRAbBdkFfW+lf0fZlAeu4Hrg+DYx5hr+kdide8fjywahMH+8nTR/9rq+wRVEKPmgi
	9Mqgcq6zUEzcu4gO9
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr52833949eec.5.1798817194337;
        Fri, 01 Jan 2027 07:26:34 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:34 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] accel/rocket: Fix the removal of the NPU cores
Date: Fri,  1 Jan 2027 20:56:24 +0530
Message-ID: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072635_621925_8125AC90 
X-CRM114-Status: GOOD (  15.35  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for probe and removal of the rocket cores, both for stable.

1/2 locks the two against each other. 2/2 releases the resets, clocks and
interrupt of a core while rdev->cores, which they point into, is still
there.

Changes in v2:
- Two patches.
- New 1/2: two cores unbinding at once could tear the device down twice
  (Sashiko).
- 2/2 has no devres action any more, which would have deadlocked on
  rocket_cores_lock (Sidong). Each core has a devres group instead.

v1: https://lore.kernel.org/all/20261230104711.12a127184be9-utsavbalar1231@gmail.com/

The lock in 1/2 follows Arun Iyengar's v4 4/7. On top of that patch only
2/2 is needed (git am -3). With Sidong's "Count a core only after it is
initialized" or Midgy Balon's v13, one hunk in the error path of
rocket_probe() conflicts: keep their lines and the devres_release_group()
call.

Tested on an RK3576 (PamirAI Lapis One) with KASAN and lockdep: v7.4 plus
Jiaxing Hu's v19 1, 4 and 5, with the resets and clocks still taken the
way mainline takes them. Failed and deferred probes were forced with a
test-only parameter. I have no RK3588.

On the board without the patches, 100 runs each of module unload, rebind,
a failed probe and a deferred probe give 1400 to 2800 use-after-free
reports per test, from clk_bulk_put() and
devm_reset_control_bulk_release().

On the board with both patches, 100 runs each of: module load and unload,
unbind and bind in both orders, a failed probe, a deferred probe, both
cores unbound at once, unbind against rmmod, bind during unbind. Five
runs each with delays added inside removal, release and teardown. No
report, and the NPU still computes the right results after it.

In an emulator of the board, with a delay added, unbinding both cores at
once oopses in drm_dev_unregister(); with 1/2 it does not.

With Jiaxing's 3/7 the resets and clocks no longer point into rdev->cores
and only the interrupt handler does. In the emulator a DEBUG_SHIRQ kernel
then reports rocket_job_irq_handler() reading the freed array, and with
2/2 it does not.

Left to Arun's series: a file that stays open while the cores go (7/7),
and a rebind that takes the slot of a bound core (4/7).

Utsav Balar (2):
  accel/rocket: Serialise probe and removal of the cores
  accel/rocket: Release the devres of a core before its slot goes away

 drivers/accel/rocket/rocket_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0


