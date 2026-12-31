Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E21606A699
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CNckVDeZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enAIbfIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=; b=CNckVDeZz+mynGfmJDsZIMRCGg
	Ige4Q8J0sZe2M/yKayZ1CPzo0IfWB2cHyKA1PLCUDf8+gj+kFEtDR3tazGjWeH1tA+zUmo2lOwq5W
	HTvDYRcgn9pJe27d7rzydK2oGb24cS8ookROVfgrP0BH4E9Troo0dP4ts9jsI5AK0JAzyfpzib7I0
	8UEzaoombd3jRa6X1onqhzR8VbYNPn0Vdbss1mq1FdLVsNwT29x31pO0Z8/mKJ/zk7SXb3x4m0ynV
	U1dgX4o5O+sJftZnxyDOz54C5YUpd47ewQn/vdi5Um4HI7eVyL1daGtrPxGF0aYA5+f5NzNOLwV42
	WEtrQyig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGxp-00000000BFT-0eaQ;
	Thu, 31 Dec 2026 14:17:09 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGxm-00000000BF7-2lBh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:17:07 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so8828628b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 06:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798726626; cv=none;
        d=google.com; s=arc-20260327;
        b=AoB1kxFXq6Wqr2KJaQ7dkdImBb82W8h6xmeT1xbBDjzt9lMyZ5/9ckY4+WszZe2xjV
         Q60XRh4AlGICvX3twA/tqPJAHrqlgQMm4kEcKbNJvlwR5TuzD0m59I+IF3+uBzGlYcJi
         CFwR39Or6BzVTfaKKZH6cTBHTX5FHyXh/P01t6kVd+b6+CVRq0/Ydehrj/O0MWqDvcyR
         DfexxKLWxsw18ap7Isz3CBmiQFAR+RK2oVBCjlXbPGLLzydJeqAk4DLHstpAfzVHVwqO
         UYrNfjEcc3YxW/jg+PxZt6tb3GqdiWWiv//pWyq5kpqT8hT6eRzwjdlG4FkYK5QnTyrI
         DFqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        fh=t/RhG8FrTWQ+13AwSDq4svvdxebkOz7mUQjh1+jMKgo=;
        b=qxMFZHg+HHrwzLJtIs8Zk1EV2mNsQZLI1z+ZoSloNQhVtdWerRNAiYPphB0FwzWe5K
         +uBabwCuuktW7rxqj0qduQQxg+8iZg+i3ebMWrxl3FKbfNKzbDWUeQ62T6sOmySFE1xe
         OSYcnUVmyDmyZEl+QB7cPv1z10RZH+qgv0aNDcC7ojuXf1ltDMEuKGTUUcofKL1K11pT
         Vtrdu7RnjOcdgCMvbotyM5GGwHwikwMPhXl4CKeJAxfdW9u95wK5fEGyk4KDd9IvoVmF
         0QzlGYuO0K4UmfhvepRAeNb2Gt+I7inWcCk6NO68bN/mTmIu3rSdfW9edhb0+Zt6YXDJ
         nK6A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726626; x=1799331426; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        b=enAIbfIvNOi+4BKaFXMNys1nz3lw01SDM2lKQsrGZJdI7d+87XRqzqVB/wbfWCj9in
         nqZOJqroFgpk1hl+fRYB8v7ilhtaYdxE53XHNGMjjgkqeHjwEJU0m6T8FUU3wVuVcydG
         8jmYlp4HIFYW4eBy6V1EzC4PElCRroes1FJAGJUvshr1AlrXr3/oKsKXpSYReKP6q3wS
         qTa69w8Da7M9TUwoD6w72DgaJZM9shEDZfdfZLX9nDDXS2Jt6bcEmpVV4A1amuYCyOsy
         V62s2HEa2oW4IyBXQzOE5RnAXOXZMvAncXLjInyWqJEDF56++eJ/CeBL4Ukge6oZK0sT
         bZNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726626; x=1799331426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        b=xsffWVH7B2oiP6t4p4EtKZqmiuWtVs8IQ8d+B9sfpX/F07bkN6lnM1Y8ZJiOiMSzGI
         DYABLG/ITdhlIPPrD9C5hH+tIzMnKDaR1KDTMWUDTNpZfGaX3tYs9SgDHZzUOId/K53n
         6AGHOHfCSkYgj8CK1GHqIvnoj/ZoIr7tBA6kFLZKUsNv7BuZnxrhre2UpdGLLhGXprSC
         LduFkhosLO3iQuuV+cIgHGekCajpN/9opmwTFukohxAoJ6LteN6wumlalyF91RR8dQTS
         JfjYgvfX4e1qHgod8bVwFjY9flLir37W4SvkWbydNeiY4z9PPFS1gUeQBCAZHmo6l/SV
         eR1w==
X-Forwarded-Encrypted: i=1; AL+hErGvhthmE5RL3yQsbkvGD6rvtHAtIT3eVAJTtzwdkTlePYlJ0jHY9o+TsZbTWemMKK0RETGbNzGiaSCrdedBCNw2@lists.infradead.org
X-Gm-Message-State: AB4q+uG6IYVOKYEXt/TVOb6I+IVacoWQLMsm2iDEO+COFWsJ/72mrczl
	OjPea1UHzKNsbSAl1do2viR4QRJftjcZq5s6ihDGMC/JPCZzdVh2uTGAAddyH2kc3rTGiYD0gyX
	xDUK6XFI9MlNpvHlLGIE0fq+urVN2qTc=
X-Gm-Gg: AZFdTZe+L9O9kCdC7tMM8hPyrln4gT1lXTa/jF0Q1GH6mgl7kMbjLjfiSOv856S1HVG
	Hz2+IllhtLrKyBJKA7lqHmT5b8bt8pKywOx63aZI/D3R3XSKUMW7HUJeSVG5MX0YX80Bha8o6Cs
	sHV6mDLZkviq3+vtKoS0aTT3ecqRHSu8Af6x6iEXZXuS5yKMC13wuC+xjWxHawQI1JlaXG6ygp2
	0fMyikI1jBG9DUZ1uy8g80BDj39Isv/2zir/7WucnPyYMKP3GszMQYy6k1eO/KTev+2yReeWDMI
	nUI+4Ddc7fTLDaacuiVSh5XrF3dxjOgZtuU5Tchu2ZSaWjI6bZDlCzrrmHUtZEFBBS1KS9LIGQ9
	H1RqecW0msdZ0cTYSNZxPkgnpqZtF0vPiBiXdaa4cnJBTeP/QBSvW+7U4z/SNzvF9JGWUfUKJsf
	yEpqwbMBYI/nKfNNwzmKCXcUymc66LMEzEPtvYzET6/vFWYlLx9YhlWOwzec5S6OOORiG2Ui67I
	VZm
X-Received: by 2002:a17:903:2306:b0:2f4:9a77:25ca with SMTP id
 d9443c01a7336-2f772372be4mr254961805ad.56.1798726625538; Thu, 31 Dec 2026
 06:17:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
Date: Thu, 31 Dec 2026 14:16:29 +0000
X-Gm-Features: Aa3M54o_ho7j80EewswsVSleqtXB6Zpbc9zMSsPjyvJfmYItLcjvS8v5ssQvQCI
Message-ID: <CAHuv4WST5ydoC3HGjjxZi5fsmeA58r=M_Oxq7pujygDJ_0V4QA@mail.gmail.com>
Subject: [REGRESSION] firmware: arm_ffa: Tear down driver during shutdown: hang
To: sudeep.holla@kernel.org
Cc: jenswi@kernel.org, sumit.garg@kernel.org, 
	linux-arm-kernel@lists.infradead.org, op-tee@lists.trustedfirmware.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_061706_701409_D07BD259 
X-CRM114-Status: UNSURE (   7.09  )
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

Hi Sudeep,

Resending in plain text, the lists rejected the first one as HTML.

On arm64 with OP-TEE over FF-A, "reboot -f" hangs while tee-supplicant is
running. It started with commit 3bb3e80faf21 ("firmware: arm_ffa: Tear down
driver during shutdown"), first released in v7.3.

The shutdown callback now runs ffa_remove(), which unregisters the OP-TEE
devices. tee_device_unregister() waits, without a timeout, until every open
file of the device is closed. "reboot -f" doesn't stop processes first, so
tee-supplicant still has /dev/teepriv0 open. Trimmed trace:

  INFO: task reboot:155 blocked for more than 102 seconds.
   tee_device_unregister+0x4c/0x90
   optee_remove_common+0x78/0xf8
   optee_ffa_remove+0x8c/0xd0
   [...]
   ffa_remove+0x40/0xc8
   platform_shutdown+0x4c/0x68
   device_shutdown+0x210/0x388

Results with "reboot -f" (f69035c81d74 is mainline in the 7.5 merge
window):

  v7.2, tee-supplicant running:                       reboots
  v7.3, tee-supplicant running:                       hangs
  f69035c81d74, tee-supplicant running:               hangs
  f69035c81d74, tee-supplicant stopped first:         reboots
  with 3bb3e80faf21 reverted, tee-supplicant running: reboots

A client holding /dev/tee0 open hangs it too, and so do "poweroff -f" and a
kexec through the bare reboot syscall. A normal reboot through busybox init
works. If tee-supplicant is killed during the hang, the reboot goes on.

Do the kexec reports behind that commit need the partition devices removed,
or only the notifications and the RX/TX mapping released? If only the
latter, shutdown could leave the FF-A drivers bound and never reach the
wait. I haven't tried it. I can test a patch.

Setup: QEMU virt (TCG), arm64 defconfig trimmed to QEMU virt plus FF-A,
KASAN, lockdep and other debug options, gcc 13.3.0, OP-TEE 4.11
(b124438b5205) as S-EL1 SPMC, buildroot with busybox init. I can send the
.config and the full logs. Not tested on hardware or with systemd.

#regzbot introduced: 3bb3e80faf21

Thanks,
Jo=C3=A3o

