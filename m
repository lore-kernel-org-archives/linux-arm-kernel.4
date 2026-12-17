Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512AD606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p3nfQB+O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfSD5n/x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=; b=p3nfQB+OhzOYlNxRtvhG9usfOc
	6Nsu8/fzj0rm5/bDc8XH99erIVyd+d/IWshBWWGIKiDateooXco7KBGz35c2zJjJEr/7CJGFNpRvF
	nVUSZgZtTF/wHM/HMh1xNii84At3j/VopDH3ufHcNFdx3434qP6wPsraOSdr12W+8I1AHANPpzG+C
	tBZcSPczf8fjScpdmaTPyAyzfVWNRDp3q4Kq138cjYMfAcmxX4ml6JEqxNvulbP/BHryDscFAzJNu
	O8iXFduAizFl3mExJfviIwbsaDlrhuasotMQl/yZwyB77gRDy/mRRU6UMjrIvlt4GYgbKG6iQ+UC2
	ZdXyPZGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG72-000000004MS-32o2;
	Thu, 17 Dec 2026 18:21:56 +0000
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG6z-000000004KN-2Ws5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:21:55 +0000
Received: by mail-oa1-x36.google.com with SMTP id 586e51a60fabf-46556b9e02cso856495fac.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531712; x=1798136512; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
        b=KfSD5n/xZeH+D4vfBG+SpAYVNA4wpr47qUmoFOBU+wS9kWVBYKJIHB660SC+gFsE0b
         H3BGxbKo47jltbKFcZ/owNCKNcTwQOwOCnRLxLobh9DJTWD0Ao4EZqI5QjY3PaUpww8h
         r4i6A6ETQ6psabyHEqNctYlITIE4bBDvoyzMzMG8dDc0L3K7dw+fHSKxxKYpiFx9ZQUX
         rPzQO+l75ssrp48kyAD4YnNj5OWnG5mKx8albs/vucnBrLof3dIVBE0pxYOjOPOwAdeg
         RgcXQG08x2eGDNXfR0xfYYMFGthFpa3KMvfkifD5qxqNRLRDwYotu3uCgccwsP4TQ9/R
         QtTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531712; x=1798136512;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
        b=uMBDlQIIYMahji1J6vnxesW8B/NiyIIVOPGNenwuoNb7dgEGPrKVQj+B9wHpo9jE2B
         hrrRD32kD76rQp983Ssg8e91/jDiFc38ankd+lT4+g81XnwYbo8a5DuquqBYB3tj8apc
         YAZ6gSeUR31fiGCeW54RNnvO1ctwCwx+GPZp04+iX3b9sdLnYAq0gjzj6Fsaa3eagPx8
         +drP0i0w7qYTRM1Dg5odh5VQoqfung76lQdPk+llV7/jRFTghJ0KM22uxFX6wjQ/cI/x
         XbbHVtxhHRnakStbm9Nh8dTX6H3ZzPTLZnNmpCVl7LiRyy1h2yVvXRoC0oTRCADwA+Kk
         QrJg==
X-Forwarded-Encrypted: i=1; AL+hErGxzmtsMyT/jg2mWUPnLWkoUxCmiaaw2L4kcEnLth06Qrx4HW6OMnuRG7VDNi4xAtLw2nSvk+XUcw3PYRz6cgcH@lists.infradead.org
X-Gm-Message-State: AB4q+uFmuFrrtNBTo3n37TncOsKb7XDlo7ZsgrGe4nV2UAYkt6DY3T98
	RFd9JvDdMNrzhvcke2+ZIH+myO9vHpzQ5GvZOSR/YrPaaSWOFrrGVeGH
X-Gm-Gg: AZFdTZewbiPLJ5NY3njdBm3jztDHHiDBtNA4sV2hPWBCIonzZ+OC46SUiM0vL3v5KDL
	mYcTFrGLh8x9ZW+E4zZ/uXZzsX6P3dmC2BcVH392UJFuQdS11nVHpZc46cgQsf2zBPURjZMoXF/
	PccIRdyuga9qZsDDGEeNZ347Kv4AZ3LCS0pPIaA/SUZ/wWWzMi+68TnpGC9bvXtPMoOtI40ma7+
	keyB0Ldevyqe3TEQCQzn8BtcnqCK0rwryyUPgDn4Ixvj400K3TpqG0QLl7oBYVn4SyEmSvmlMaQ
	kKWrQNV4CUtpqIRhu/4T2O5Cv5x9j3TSSUtM1g1bZTla3d1dTe/4WnF0pYK6VfK8vf8V0071RtC
	2R62JU+Alm8IwVf0upfPbViWbiARkhjBKd0CrxhN9C7TdjiHESz4yiLPws4+/aYGdgMewBt/9xR
	sk+5AWN3SC2TlV+uUeUv9dm6W6rM8217sXHemky6rzza3j17DJkRRwLg7H3wSxP247ZOILB0rWI
	7u2WM3aY1ITdLRczzbPurX9nhRcKYR7lDRoiT/RKcGNpTgAEHp5K3cqyjHSgU8gEOGt+KcXee2d
	Sn+xuP849MA0V0unGVqP2GdiLrpI5hmPNPZ1CStQGAVaXaVn8yj8CWwdpRqvoWcMr/WaHzxkF9s
	XEYxBg+hqTBGnoH3frPo7kFnzZDYO0V336t/RyzeAevuqealPwh3RDF8lExy72vJxVyq/mGx42M
	KffTiVMdMlI2W0Vop0/FgS/XsCUzBPn1AXSdZNxurDt6FnOdIX1ONcyk0rCsRMzz3XvVXcrcxJs
	DoH
X-Received: by 2002:a05:6871:70c:b0:4b6:e043:589a with SMTP id 586e51a60fabf-50b4c829ff1mr2604725fac.1.1797531712385;
        Thu, 17 Dec 2026 10:21:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b00782f0sm8250627fac.0.2026.12.17.10.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 0/4] serial: 8250: finish DMA and RS-485 shutdown fixes
Date: Thu, 17 Dec 2026 11:21:40 -0700
Message-Id: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPS26EMBBEr4K8jjE2YQisco8oC3/apjP8Yhs0o
 xF3j4FZZBUpUkutUle/Uj1IAI8QSJs9iIcVA05jEuVLRnQnRwcUTdJEFOLCBX+lYVEDRrq/yZ6
 +iaqgFm8Q6Mppc5G1LmtlGwskEWYPxy0BPj5Pnd6/QMcd+XR4+F5SbDxtRMkANHqANutinEPLm
 MOYX8GP0OeTd2xeFAt6YD2Oy42dh93DnAd37ViM9zzJLG2aqBFHR/b0DkOc/P2ouvIj7Nmq+rN
 VmoKWyuhGGisqyd/dILHP9TQc3FX8gyUSy6iS18pYI2zzm7Vt2w+cNPWskAEAAA==
X-Change-ID: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Tony Lindgren <tony@atomide.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_102153_733132_942E0773 
X-CRM114-Status: GOOD (  16.23  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The remaining patches address shutdown races in 8250 DMA and software
RS-485. A DMA completion must not restart a closing port or deliver
data from a terminated receive buffer. RS-485 must retain transmit
direction until DMA and the UART have stopped, reject unsafe live mode
changes, and release the transmit runtime-PM reference on close.
A termios change must also wait for an unpaused DMA cancellation before
programming the DesignWare divisor.

Eleven patches from v2 are now in tty-testing. This revision groups
the four remaining DMA and RS-485 shutdown fixes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase onto tty-testing and resend only the four outstanding DMA
  and RS-485 patches.
- Flush receive DMA before releasing it on shutdown and clear the
  running flag before a late callback can consume terminated data.
- Wait for an unpaused TX DMA cancellation before applying termios
  changes so a DesignWare divisor update is not silently skipped.
- Keep the existing console GPIO behavior where sleeping writes
  cannot be fenced against atomic console output.
- Link to v2: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Keep DesignWare UARTs in loopback through divisor programming and
  LCR restore. Pause DMA across the bank switch and avoid clearing
  the FIFOs when the UART is idle.
- Use the TXEN workaround for the final TX interrupt after DMA
  completion, cancellation or a delayed start.
- Check both THRE and TEMT before live RS-485 changes. Update GPIOs
  under the port lock when possible and reject changes that would
  need sleeping GPIO writes on a console.
- Cap the shutdown drain at one second and avoid repeating the
  serial core drain on suspend. Preserve the post-send delay.
- Link to v1: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com

Changes since the separate submissions:
- Clear stale divisor callbacks on removal and direct replacement.
- Pick up Leo's Tested-by for the DesignWare divisor fix. Try DLAB
  first on fractional ports, retry the full update on BUSY and
  preserve the console's interrupt mask.
- Split RX trigger cleanup on removal from replacement on registration.
- Keep a full aligned RZ/N1 buffer in one DMA block and synchronize
  the buffer and arm the UART before submitting the descriptor.
- Account for completed TX DMA blocks during shutdown on both generic
  8250 and OMAP so resume does not retransmit them. Preserve RX data
  from completed transfers and paused timeout flushes, and serialize
  the final OMAP RX flush with its callback. Let an in-flight MediaTek
  RX callback finish copying data without submitting another transfer.
- Separate OMAP removal, RS-485 timer expiry, DMA flushes and live
  configuration changes from the TX runtime PM fix.
- Mask THRI and clear pending DMA retries when blocking TX at shutdown.
  Honor the RS-485 post-send delay even when shutdown precedes the
  final TX interrupt. Keep the original deadline if already armed.
- Consume the RS-485 start timer before synchronous TX and ignore
  stale callbacks when either timer has been rearmed.

Previous submissions and their revision histories:

DMA shutdown (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com

TX runtime PM (v4)
https://lore.kernel.org/r/20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com/

Changes in v4:
- Restore the RS-485 idle direction after masking IRQs and releasing DMA,
  before the final FIFO reset.
- Stop late TX interrupts and DMA callbacks from refilling the transmitter.
- Link to v3: https://patch.msgid.link/20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com

Changes in v3:
- Drain software RS-485 timers before generic or OMAP shutdown.
- Serialize the final TX PM put with CTS changes and allow TX on reopen.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com

---
James Hilliard (4):
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250: keep RS-485 direction through TX DMA completion and flush
      serial: 8250: serialize live RS-485 changes with transmission
      serial: 8250: release the transmit PM reference on shutdown

 drivers/tty/serial/8250/8250.h      |  85 +++++++++++-
 drivers/tty/serial/8250/8250_core.c |   9 +-
 drivers/tty/serial/8250/8250_dma.c  |  88 +++++++++---
 drivers/tty/serial/8250/8250_dw.c   |   5 +
 drivers/tty/serial/8250/8250_mtk.c  |   3 +-
 drivers/tty/serial/8250/8250_omap.c | 107 +++++++++------
 drivers/tty/serial/8250/8250_port.c | 257 ++++++++++++++++++++++++++++++------
 drivers/tty/serial/serial_core.c    |  90 ++++++++++---
 include/linux/serial_8250.h         |   1 +
 include/linux/serial_core.h         |   4 +
 10 files changed, 523 insertions(+), 126 deletions(-)
---
base-commit: f10f7fa12987c3a386076e23c3b85a1ded49de40
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
change-id: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


