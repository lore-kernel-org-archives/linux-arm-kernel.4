Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71E8606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S72M26jY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BndW2ubm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=; b=S72M26jY55K++SKhPMwMizuDdR
	KvwlJfgTuXkN1nguGmVaSFNhgAM30aFWzp9a/5/vBOEFOCbhotZS3A9Y7irCdAezzB7TmoSarKWK5
	v6XVqEsHgn3axrlY9Oo5yxTIWeLVyTh/xOnLyvK6G+m6C2UgtTFm5f8SqngHIFNPyFBZ6+PPqLG7V
	r38wHut6MlAYQ7Y//mDaYs6ux8eqyXsnZCQoUkNQDZLY6dpEcjfrVVYTfyLLKxQJh9AIwdOHxFzCp
	mv1f3IPgNbvcaM/TNUZiPOFqEMVMoNXVzTvzb35zLa6waiXUlXxnptTN85vXZMafQNAW/FUUdXCBN
	gS6lrYqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciBC-00000004mza-2ySe;
	Sun, 13 Dec 2026 11:55:50 +0000
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciB8-00000004mzD-3S9B
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:55:48 +0000
Received: by mail-lf1-x134.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1683445e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:55:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797162944; cv=none;
        d=google.com; s=arc-20260327;
        b=LL//xjx0sUKOksxeif1iWzX8fXGfEx83tRsmh2mTdR2+rvDRK0c+iJMuSs10e2E4vq
         6aQWaLhgf5pY6VoqTgjVhYvjzr5iqMlM38GzF3pLQVtR3rxPkGBpP2o327gBPwLqBT9d
         FlATjwUF9CINIhRNCg3vMFlCFa40IYqP2e6iispKgLvilJRxAy6OlqsV0Ow6pUds9GMA
         3mNuV7uSNdWsnS99/uQmOh2i9za1kZzp9DCeKD/pety38WDQJX8cJT03mihxZ/LpoTXH
         8QZB4U+xQMUQh2IIny3DbxDbssXiq2yT8Ry0vyZ78vtaGj7jY8ADHHKSx5JI0M3kpXr6
         JfYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=;
        fh=FgwKpOyNcJUt3v4PUwEq0s1itbqxjNEfOg2B1KFPf3g=;
        b=f3WITILwqAumuRkKw9I6PXlzSihFsEZBq8+8cA2Y53CWGi6AzxHQxQGHqt8fLl/mjD
         Gmfhco0IcB9jzAy3RZmSBYegQ/nNMdcx83c7EqDrmKtF6zzxMF0X2YXQ1ysfyNo9ffmo
         S6bVTggTRR1ke1/K3Dtn/FRhAlDNkrUzUega8qvrbERg2goN1QEaYroKVDWIYIX8FAiX
         NOR2szKc8eMbpFUm/2LyekVWAs0Kespn3ojOjK0bW55kPe2oGZuOQOznHhuVi+ckqR51
         E/QV3viWQyu5CYCPpl50kKdlsNRVWms1roe0WB3lBPipmE1X89P+kKqJ1h5Afl82aoBn
         wgmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797162944; x=1797767744; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=;
        b=BndW2ubmE3/ZutgAsMdf/IGHPq2cTWNOs8Buts0pxGDkwN/yGAcMPgbQxyTze5NZmG
         EuHzbIK4E5JlAokB/ARQBQ0Oera55HkODjVSXR5rQ6LJyvI6aYn3wEYDaB+YAFcKxhMz
         cA7vcFAbdoLEOcxlsvfZbe+A+8g8ewNWWO21O3CYA3qXwVbhwoZe+HL+Fsco6OOQ0Yi6
         6pFkaBD64k9uWW1fPjQ2wWDvNbYrUpfVn5qd/TF6rwkUdXEGD1JP37RBeZ6kpvfRmxzU
         3VLo9YRotJqo7ChE1LjjrpyM4qB2milqQAWWqU/5IwcEVXhotCZy9o6+WCHQdF7wzsaV
         hUuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797162944; x=1797767744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=;
        b=fMhEzZCyB9q/5DfMQ8KguUovYkJADq9zd5mhHCe73JyRFg3OuXsie6dzWMSNhNsWFj
         ieVqEebrn2HdMfs9t1eQBafmJHO57TXjOF9nYAegUSCCXdrruaUrnIol1gauBQ55enRE
         9hfac0LEo3CasQ57Ra1/6KprXt2zsLKliUy3A0WScTh4xI4U06VO+/VPxsD/SNtAKedG
         O5tK9OJ5U1eGNAp/xOS+CoVoMpmKLQPPfp6MRluEk+Fw0z/ARHRw/0aUdvrEdKOPxQ2V
         6RSRVTT54TPaDAO+SlYeq3wgjHN7tQvuNANszbWuWpq4FiwaVhhWvnNMWVcNXX12ACbu
         bRVA==
X-Forwarded-Encrypted: i=1; AL+hErEi+09fV30uHiD5qOIkCjOiNPp98MOtbCEcXN1j2IY/WrxSVnCrv8qEaevcG90oy5Y5za7Lu3a7dQ6L/dhuqdwi@lists.infradead.org
X-Gm-Message-State: AB4q+uGyf0A2J5LhBctiNznTrMxx2v05r4YFJnFVNmr7k3dmKQllDej4
	DRugF+lo6xM3R5BxamAwtrQWg8rrdWE1ptznH8Ybm84xLX7G3jxN0nubiik+1Dqojb5mtKpEQt7
	IEN/nmlESEImyqlWEQm/Bb9ut3Xnh/VA=
X-Gm-Gg: AZFdTZcD/KnVpxsZjnTml4ZyOUJnuviGZRve9MZUMYpqjOD2fyj23IikkUbnJspszRa
	dJZE/UXhm0p59/VeGiR/oPyfZzi1HsuGnPvxLYO7zq7UH3hVAr/z2vPzsqkAgg1Aq1CWBSoHXLt
	yGRh9FipCveTYxHP20xB64If9CziQN4KSgQ1x2oORp6ZnYDkmzizpEOoHiJrxc5kW+iVz45B8gU
	vUYRLAh6jZ0CZAncXdx+2pU06tWpqu5mA9R+pwvgwgOAfkFZ3TMjjFnnvpF8MjQPfzo6ILEyHnK
	Jyszhzrz85saSjYHk7WNaBXvy23/ALba0UQ4neH3iSYWPJvw2Uf0PZdatbZfnQhvoTxQErV+qRb
	zvlnuBwFiuHjWzvjQIjEGQcf0P7sfe/uaMVNhpVpXRSw/44t154ja6jV06fi1DgC8fpk1vPc=
X-Received: by 2002:ac2:5691:0:b0:5bf:d6a4:a133 with SMTP id
 2adb3069b0e04-5c518360480mr771095e87.3.1797162943922; Sun, 13 Dec 2026
 03:55:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Troels Vognbjerg <hekatombe@gmail.com>
Date: Sun, 13 Dec 2026 12:55:32 +0100
X-Gm-Features: Aa3M54rXfoNunFEYU8-86xvHOJ06K7Su-QM8aNob5Tz0gOLjhAJsjEHJyiEec7M
Message-ID: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
Subject: [BUG] arm64: SMCCC v1.1 register clobbering on Qualcomm Glymur
To: Mark Rutland <mark.rutland@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_035546_893960_8952760E 
X-CRM114-Status: UNSURE (   8.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

While testing a KASAN-enabled kernel on ASUS Zenbook A14 (UX3407NA,
Qualcomm Glymur, BIOS 316), I encountered an early boot panic in
arm_smccc_hypervisor_has_uuid().
As far as I can tell this is caused by Glymur firmware clobbering the
x4 register during the SMC call.
Changing arm_smccc_hypervisor_has_uuid to explicitly declare x4=E2=80=93x17
as potentially clobbered by the SMC call made the kernel bootable again.
However the system still struggles with odd lockups and spontaneous resets
that I haven't been able to pin down the reason for.

The panic message:
[    0.000000] KernelAddressSanitizer initialized (generic)
[    0.000000] psci: probing for conduit method from DT.
[    0.000000] psci: PSCIv1.1 detected in firmware.
[    0.000000] psci: Using standard PSCI v0.2 function IDs
[    0.000000] psci: MIGRATE_INFO_TYPE not supported.
[    0.000000] psci: SMC Calling Convention v1.1
[    0.000000] Unable to handle kernel paging request at virtual
address dfff800000000000
[    0.000000] KASAN: null-ptr-deref in range
[0x0000000000000000-0x0000000000000007]
[    0.000000] Mem abort info:
[    0.000000]   ESR =3D 0x0000000096000044
[    0.000000]   EC =3D 0x25: DABT (current EL), IL =3D 32 bits
[    0.000000]   SET =3D 0, FnV =3D 0
[    0.000000]   EA =3D 0, S1PTW =3D 0
[    0.000000]   FSC =3D 0x04: level 0 translation fault
[    0.000000] Data abort info:
[    0.000000]   ISV =3D 0, ISS =3D 0x00000044, ISS2 =3D 0x00000000
[    0.000000]   CM =3D 0, WnR =3D 1, TnD =3D 0, TagAccess =3D 0
[    0.000000]   GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0
[    0.000000] [dfff800000000000] address between user and kernel address r=
anges
[    0.000000] Internal error: Oops: 0000000096000044 [#1] SMP
[    0.000000] Modules linked in:
[    0.000000] CPU: 0 UID: 0 PID: 0 Comm: swapper Not tainted
7.4.0-rc6-next-20261211-ux3407-kasan-00292-gc06b7be638e4 #43
PREEMPT(undef)
[    0.000000] Hardware name: ASUS Zenbook A14 (UX3407NA) (DT)
[    0.000000] pstate: 604000c9 (nZCv daIF -ALLINT +PAN -UAO -TCO -DIT
-SSBS BTYPE=3D--)
[    0.000000] pc : arm_smccc_hypervisor_has_uuid+0x164/0x1b0
[    0.000000] lr : kvm_init_hyp_services+0xbc/0x1a0
[    0.000000] sp : ffff800088717bd0
[    0.000000] x29: ffff800088717c40 x28: 000000000000000a x27: 00000000000=
00018
[    0.000000] x26: 0000000000000001 x25: ffff80008a0bafe0 x24: 00000000b06=
ce000
[    0.000000] x23: 00000000b05cf81c x22: ffff80008a6acc80 x21: ffff80008a6=
ac000
[    0.000000] x20: 0000000000010001 x19: 1ffff000110e2f8a x18: 00000000000=
0000a
[    0.000000] x17: 0000000000000000 x16: 0000000000000000 x15: 00000000000=
00000
[    0.000000] x14: 0000000000000000 x13: 0000000000000000 x12: 00000000000=
00000
[    0.000000] x11: 0000000000000000 x10: 0000000000000000 x9 : 00000000000=
00000
[    0.000000] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 00000000000=
00000
[    0.000000] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 00000000000=
00000
[    0.000000] x2 : 0000000000000000 x1 : dfff800000000000 x0 : 00000000000=
00000
[    0.000000] Call trace:
[    0.000000]  arm_smccc_hypervisor_has_uuid+0x164/0x1b0 (P)
[    0.000000]  kvm_init_hyp_services+0xbc/0x1a0
[    0.000000]  psci_probe+0x2f4/0x320
[    0.000000]  psci_0_2_init+0x20/0x38
[    0.000000]  psci_1_0_init+0x1c/0x68
[    0.000000]  psci_dt_init+0xd4/0x130
[    0.000000]  setup_arch+0xf8/0x170
[    0.000000]  start_kernel+0x9c/0x520
[    0.000000]  __primary_switched+0x8c/0xa0
[    0.000000] Code: f2b0c000 52800000 d2d00001 f2fbffe1 (f821689f)
[    0.000000] ---[ end trace 0000000000000000 ]---
[    0.000000] Kernel panic - not syncing: Attempted to kill the idle task!
[    0.000000] ---[ end Kernel panic - not syncing: Attempted to kill
the idle task! ]---

The relevant KASAN configuration is:
CONFIG_KASAN=3Dy
CONFIG_KASAN_GENERIC=3Dy
CONFIG_KASAN_INLINE=3Dy
CONFIG_KASAN_STACK=3Dy
CONFIG_KASAN_VMALLOC=3Dy
CONFIG_KASAN_EXTRA_INFO=3Dy

Best regards
Troels Vognbjerg

