Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685DE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hrvJR9qA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf6Xe9kq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=; b=hrvJR9qAbKK33u
	2dec9a+k3bSZksnyb3gh1ccuQHo4p/A4d4lpLt/ZOjfxv3fd5q25lz+a+mkr2uuGdIlf4kGzxqR+d
	5XqM5Q0Jz09H5UqfwiYtL8l/zRjVOl9mpCYRQ8qZRyPxLzH7lbnPIBj2FhlNd4+2nzi0dUzjQ1y82
	5m8nsHDfCjaem0q6uKqk53Euol3Apv6rLrbxJEOMJVKfJ8Q37XSMDR/WYrC272BdqvZr1+hbuYRHv
	5Tm6fnaMWQVO3Tbbbd3yDoTTno8i4mk5rNreQdO6mvrijE9YfkpYA46R41yMgXnZwJz3+7NTPHYxu
	9nuN2P0JFIRl62HMfymw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafG1-00000007DUs-0Mli;
	Mon, 07 Dec 2026 20:24:21 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafFw-00000007DTS-4BKr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:24:19 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b502b9b702so37622557b3.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:24:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675055; cv=none;
        d=google.com; s=arc-20260327;
        b=GA8+IvmP1nuA8YlykoPaBqOuZQIi/t/3KMaRTmDQBCirwK+DTEo6a8bNUnyXGrR2T5
         HXQ5Dtt0jQSur/NXEukxgtWZ6qL7iUUxQtGl8ayxmBEEgFJtBvYNlk3aoudiM+UGPDjo
         jnfFAlRRUda2ntOt0OitosL/Su880o5BclBIdG+m9wiMSxGOw8ufsOHE4zqcXSnShBKC
         ACMEEvqjk2aQVK9S9D0RlkQey6p5S7Jl1kLMX66OJHpZbVocQzQd+ruQP90q5SHF1FXp
         8JBVeZyQMytmJVqI9KUSnJYiX09zeVwg9Bp7ULGmZfUFy7RlVIL7tR1/UCD+VfJPU5pB
         MGCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        fh=cTKIDpd70dNtTsdBS3k4/EY8jMeLCnccKNoNkzUZKWQ=;
        b=NKa5jYFCQBdFlafPlGMO+aLlXyXB1PArKCRFm358p8v3fNXjBRKu5lfZB9OrHqinKw
         rDeHxBt6Xo+ZJPH7Jq0amYWBMyfV644Zz8wEEMWFJteuov91fHeR8SFamw7YGOr+oJPd
         luW5woZDekRuuu520CJINkZmD2QTcQP0pMK6OrrrK+d0bDABaJmsMkX7uvrPymP70hjA
         GNcr/k+nh4zdgt/eCk8pOQp3js/n1d7oXV6RJK49Xp05+ldd7OAOo7mdroE+DCdkoSnm
         Lwa5OfprI0yx6fDRtud1BZ1uS9kNrJu7I2DnVe2L0umwpMNhER83+8GARFCWFBOejSNe
         CnYw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675055; x=1797279855; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=Vf6Xe9kqPO1LoHsXDfeQJaDBB9d9CxqHSSUeqIWzU1197OhdUUmJKDBKqCL0t9bsBC
         Ds/+SCDbiQn3r3zCuXhh2qOtVW+V+ir9oMIZD9hkyDyLx+ctAPSDtEJjnnLU1Yclw1xm
         Sft2dx+AfRAGhecpQsDkjq/JcbY7c2SMKRklX9HxG2CtbeY0AOgxAxHeRpKVCkAOqMbu
         pLs6I3DITGreV5iDUezXQLuRTXdoCWALtnUY7RuwvbfA+vxBMNXUppexyTsEItaJfJZ8
         qCc7vrLCUNdtj428O1at5KzgYk9pqFrXcqLYtXChTy2fGjv+Kpi9rcY2ypbVaxYOwmPE
         EU2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675055; x=1797279855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=jEWXDl9gwfOZl/so50zMvm+EfvlHkBnZMVK1QatabVRBe++yDimu18k5lfqFKipIi8
         QxZOMNw5nYmR8Di1E8OmVDYgyQ2/sxI/EcAd1Y2BQ88w2rpRdgOKIGKP4p0m701/4Dys
         Q4OGHcYM0xBQN67I8gRDtbPfP0OT/UE51m5nCQqJpEb0S/h1mni/WzflyYGRrINO4jlQ
         U33ef8Syq8f0GNRZPKplgmqFKIE/AbnWyXHqOxH8QrbtyIqfEGe7mTD2cCQf796wPyds
         gQqPSdMU1HujCWitMBj0ypgSW6oQNWLXPMv087RXuD6KdiisXNCYhQ2NdtnpTGIE0AHk
         oZvw==
X-Forwarded-Encrypted: i=1; AL+hErGqz1AlshPaZ7xEFJgAACmeYchLkaJGzKfJN/QbNSVTj6PhBuYC0gzSx7AEy4TZKldtoJIoeWF+g4uCw5qMb6G7@lists.infradead.org
X-Gm-Message-State: AB4q+uGv0I9q+c1jwylJV3obloed2t53xMOzz0w1kgwM/p1RoUpklcox
	fCMtzUQxLGKKoAyb1FOvrE2M4dqpT4SoW4iEzCrdjxe5FvCNgCXgm3849r4eJ8x7RwqBy7lFY4F
	TwLijhvOI44q4yVKY5l/9zlIPBGQRdX0=
X-Gm-Gg: AZFdTZcGz0yxU0C8KEPKx2HIwT+J7T0ITAP86VzdEoD/mnNY8tzoNin6jr4da/Jpptu
	KvQSRTqZ9gIPgJZhRI96HeptLs6Xpepcl7jde8eWcwXrQoRNGPbR46L7oyOChZk6VU5TfZxXMgr
	tb/VksaI3aif6ClZwf/LiIW9j1bPIP/8rGJhF52YXp3cr5dvWoGe0xuQCsZNWXVXrodSIni3HrO
	sWOaKQueggJBfR1Z6cUzHiXTYGjIwNy+2Jz9pOi58PMtCF0wAYZAtMLIfLoKaAFYVsdZD3dh3k3
	WgXtHSdOthDq6OcmPYxk7YjrDUsZfX7Cphx/SqQr8Ls7V78Wzi466S0bLUOGlYQMYhfgRFTZB5R
	VqNfo++jzyXWc3u9QEt91azIfXCJOlna3q2cJAXrQYcTkJ67++jYQIkKbY32mmu54/XmJyCZQ8p
	G2UQk31PuDgBUONfmOj8gd3+P6mYLfFyX1Ugk0efsUhezHYWkwjU6vZGgH+Gv+GdHlJDPSXJjvA
	Okwag==
X-Received: by 2002:a05:690c:d17:b0:8b5:ede3:ef27 with SMTP id
 00721157ae682-8b660dd8f27mr43063607b3.62.1796675055270; Mon, 07 Dec 2026
 12:24:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org>
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:03 -0500
X-Gm-Features: Aa3M54qkipqkbWHTd-ps54JdUG6Wnuy5siaonkeP3lECBg8DhbhykoTcXC9YnhI
Message-ID: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
To: Lee Jones <lee@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Alexander Aring <alex.aring@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Chris Lu <chris.lu@mediatek.com>, 
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Ho-Jeong An <tedd.an@intel.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, Jukka Rissanen <jukka.rissanen@linux.intel.com>, 
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Ohad Ben-Cohen <ohad@bencohen.org>, Sean Wang <sean.wang@mediatek.com>, 
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_122417_084431_F835C360 
X-CRM114-Status: GOOD (  13.61  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee.

On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Bluetooth
> 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> reference and device teardown serialisation, Intel PCIe ring index and
> NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> lookup safety, and Qualcomm memdump work cancellation.
>
> Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> Cc: Alexander Aring <alex.aring@gmail.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> Cc: Chris Lu <chris.lu@mediatek.com>
> Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Cc: Ho-Jeong An <tedd.an@intel.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> Cc: Kiran K <kiran.k@intel.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-bluetooth@vger.kernel.org
> Cc: linux-mediatek@lists.infradead.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Matthias Brugger <matthias.bgg@gmail.com>
> Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> Cc: Sean Wang <sean.wang@mediatek.com>
> Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
>
> Lee Jones (10):
>   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
>   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
>   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
>   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
>   Bluetooth: 6lowpan: Unlink devices without allocation in
>     disconnect_devices()
>   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
>   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
>   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
>   Bluetooth: hci_bcm: Avoid dereferencing freed device in
>     bcm_device_exists()
>   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
>
>  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
>  drivers/bluetooth/btmtkuart.c    |   3 +-
>  drivers/bluetooth/hci_bcm.c      |  22 +++--
>  drivers/bluetooth/hci_qca.c      |   2 +
>  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
>  5 files changed, 120 insertions(+), 86 deletions(-)
>
> --
> 2.56.1.915.g69d5ec7298-goog

Sashiko flagged 2 problem with this set:


--=20
Luiz Augusto von Dentz

