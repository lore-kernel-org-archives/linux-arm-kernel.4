Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C86606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qvAOLD5D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=waAsx7uY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=; b=qvAOLD5D59PMMaa07xg/6Mnpd5
	+0yGvDlp2Pkqt3bwnb2xbiXrOCYjAW/ew4TiNJOtV/DbOOiW8m2fWy73AVqJ67/Y2BZArOAE6i3ns
	4gjmMRq3AyKB0am3H3BcqXmPVZnG7WZgU4E76Gl0FADa23fS/dqP4/c+5tl3AwYYXstwlJUIJCla1
	2REANVNspqEGV8THbo6w9JXuUFcbaFcsIC0BCvnwuvf6jCPymuqJy3XeDjpWBjORwPAm7bpRV9f8e
	hoAflcritJQLSnnu8xBptr90s5v/2ok3eRSKnRuNh5+F0kW/iGuQhcyy2CTEHpimat4YQ4cZ1zCKK
	GymZL2Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqPM-00000005NRS-06Dp;
	Wed, 30 Dec 2026 09:55:48 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqPI-00000005NQT-3ujy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:55:46 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3944330a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624543; x=1799229343; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=waAsx7uY1qkCFDw8+yL/4HpHgtnmeJTwdvkgszcCx4Kph2TpQV178Uwti6qa3EkyDJ
         vRYMPd4ckq+6aRrVsdMbEQbR1/B6P3Az4TdxNu89fbZsML4qAwH444aasmk+G1k8lVny
         /SPeoEcll/PiR9rTCzEPXgaMjQIvJYEDHab1qgjEnEfU8PBrJ/6uC07hK8LnzHhZLdM1
         VNPawLsufXYo64rPQVJujwNvWJyPML4Zw+SrEYieBhPoXb2SS+t/GKXO2kwzJV/2riXf
         PhfcQBHegePVaIg/BUI7fS048f7zj08QM6FxhudHiJWl7zLxi4ZFNem4axdonHeSycTy
         /zGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624543; x=1799229343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=BSpYAxhnjEonWGYa9Za52mVDOD6+Qe0V/VjTRGe9OR3SbltNNqmGOHjXwt7efKCop9
         FvS06HN+jZFcf6NO6RDo6yjKph6yeNPyTh7JeaE203Kz1y1nojVW4LHNpvoH+niOoDah
         6sVJUC9LHCficzPLJZ6+B093fRue9Qcu4RMtwrqbG/haoRDQ+WQvVi4bC24g1sP7mhbA
         nYn50wQKVnQ6ymDN1ZjoO6UBH6VLrqtWq+XHJqWBizEwjD4LYxVHEFJYSAaaXF1x7g0d
         7zExneoSDEeRGai5VSd1zpwtbexc75Hg+45viQvB0RLzKe5+zIrtitIQG4J+VHFxFwUg
         XhWg==
X-Forwarded-Encrypted: i=1; AL+hErEeKEFSfEQkIbqWv45gXq/E91Rw7+WEpCHFnMRAawRcPmvyBsRRHGvgPW6OCK9vd46mkt4DjhG0Azplne5gcyLw@lists.infradead.org
X-Gm-Message-State: AB4q+uFImatqNNnfgdaMQuzm2+rdG68g1DXF+BrXqfI3Qs0uq4MwzLDk
	zhLXSs2qxcTYxoB8l0B3xZdO6aAfJVSKY4T3SrzikHwrqDe7ew2/qLmf
X-Gm-Gg: AZFdTZf/8kQtDsQAnoAPZKZ3hrbZ4XyupaqnYfP9h5dPeiM5tDUmPkj85zQBpkCC/Pb
	N4CJAApX3FANyV712/DEb7zAxzQBcY225nzGLdUs3GQ+855HRzX7wkjWsVVoWMmKJOnO9zw3cTu
	eVcKfzDmQ/QkG3E+TpYnSBslHc+SGEiu6H64xdD4Tb3aL5MwG5TFOcsGbET9cspABFG6TuZfo4R
	2PpXaDtNfugUv+Og3Z7v7tD9bLyG+QuSKVfZ7FN2JPmzb1Z+0oco9tQlV7fakBd1074Dic1hiRo
	IvGHHDIfHsis0sCrTny6DtM2n29IgY+z8jift0wF0u38/+qXlyaVCkoiV6Jx/irF3pLWqwZPaMV
	d/i06BWeq7hwNBVucQAfUdi3XHL5cd+H8YciQtBuOql/RJY1eD5VWrxCXxm2/WE8lYrv2pt/S+e
	MI1QaDwQBJ/YhFC6iU0y7XpBVSl0Uid163XI0AHBcNkk/ca5pc7Erbr4jrt3wyZEcMMxCmFHVDp
	H8UmMc7w4nzTz5R1andIcEm6rhpM5vvWxce/YW2HTG+rh5twb3lYL56wtAiMrQe0Y1cUgaALglh
	HnHe+nTg8f9wBxz6CKcDViXLHvo9k2jkPGOXbYVU1+WkFy+Vd+uUbPNeyJ8EwHQRaaiWhMENN20
	Tr2hJtbJPZ2QvkvfI53ICnfHakBYaWg47CURANQu2e2eLCjM=
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22670876637.60.1798624543488;
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 0/2] Input: Add Nuvoton MA35D1 keypad controller support
Date: Wed, 30 Dec 2026 17:55:35 +0800
Message-ID: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015544_972194_C7ECBB7D 
X-CRM114-Status: GOOD (  14.72  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmitry,

This series adds Device Tree bindings and an input driver for
the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns,
hardware key scanning, programmable debounce, and interrupts
for key press and release events.

The driver manages the peripheral clock during device open,
close, and system suspend and resume.

This revision addresses the review comments from Dmitry Torokhov
and adds support for the optional reset control described in the
Device Tree binding.

Thanks to Dmitry Torokhov for the review and Conor Dooley for
the DT binding acknowledgement.

Changes in v3:
  - Fix the stray space before the tabs in the Makefile.
  - Document why the running flag is needed when clock
    enable fails during resume.
  - Remove the redundant running check from the enable path.
  - Drop ma35d1_keypad_release_keys() and rely on the input
    core for key release handling.
  - Use for_each_set_bit() to iterate over pending key events.
  - Use devm_kzalloc_obj() to allocate the private data.
  - Acquire and deassert the optional reset control using
    devm_reset_control_get_optional_exclusive_deasserted().
  - Clarify the scan timing and debounce intervals.
  - Collect Conor Dooley's Acked-by for the DT binding.

Changes in v2:
  - Add optional resets and reference input.yaml.
  - Fix interrupt, clock, and keymap formatting.
  - Use guard(mutex) in suspend and resume callbacks.
  - Rename error variables from ret to error and explicitly
    return 0 on successful resume.
  - Remove the unnecessary linux/mod_devicetable.h include.

Link to v2:
https://lore.kernel.org/all/20261113084852.32727-1-fyhsueh4linux@gmail.com/

Link to v1:
https://lore.kernel.org/all/20261110111419.89535-1-fyhsueh4linux@gmail.com/

Thanks,
Feng-Yi

Feng-Yi Hsueh (2):
  dt-bindings: input: Add Nuvoton MA35D1 keypad controller
  Input: keyboard: Add Nuvoton MA35D1 keypad driver

 .../bindings/input/nuvoton,ma35d1-keypad.yaml |  75 ++++
 drivers/input/keyboard/Kconfig                |  11 +
 drivers/input/keyboard/Makefile               |   1 +
 drivers/input/keyboard/ma35d1_keypad.c        | 391 ++++++++++++++++++
 4 files changed, 478 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
 create mode 100644 drivers/input/keyboard/ma35d1_keypad.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0


