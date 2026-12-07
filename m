Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E39606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=geiLnu4q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zhnga2aC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=; b=geiLnu4qpHiNG3
	kAw3dFBzDE1bMi1gSfjlDyYtvtHio6DTx96bzM4vn6ts35c3Bzdu9spdLb50rSkKpqYJSPM5uGyP/
	qwotM4m2Gmw5GsHk3tLoB8sqylo0CmtWqTYuHO7bLKpoqNDmizKcQ1mlrcn/xdecVgbtFzvsfLq7H
	OOolFGL2MueJBfrd6+cMdbBJHv2Vvewp+2ZcAHW53dwOYORj0XIZB9frvwCyx2zbkConmRSuLwdU7
	ou3lAB6JieR/7m+t71/GowetyHc9uwyMACbD/tsE9EwwPKAvFyo2exzhFLs+7GJtsXS/pDVt8tT8t
	Hmyjy5UHKiIXmD/uLF4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafGv-00000007DmF-079A;
	Mon, 07 Dec 2026 20:25:17 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafGq-00000007DkP-0EFK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:25:15 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b10d24345dso30978687b3.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675111; cv=none;
        d=google.com; s=arc-20260327;
        b=c0eZPV4rQHeSP1T9i0QnxS3DavU8mLB0dgT3STbKH3a6N8gWxJ6ho9AlRs97wbfGDS
         NWPKuEZwAjyPGk/0IP+W/UTpXv1epNRve+5UP7Xe2HE/8HJlh2dxDN0iy+2+7A8jd2BI
         f3ZziF96P9Om2FbFAesSFrcywkwxK9h8cRtjAXnLrfihG0lsYbUlMkFMWhRfhP1fx/33
         3vbM+OLpjwTCxRJbTvyb4FuO8f3Jxzatqy8QwSxP2iCyRXHjhnzW/fvJmBWjD59Jb2W1
         iGe7BfV71I3P+q1S489FbdONDzllTwV0Xdryyt4fFl3OOIF6KAaV9hmq+aIQMisTLSze
         c0FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        fh=aAb9BgQ3gxCy0HbEqr1MfOxybN3VDm7J0zj5OOgVQmU=;
        b=OM+4/VR2ZqNVFL4FRFvKpfJUYA6wKyhCpY/LhnfEW8wktAhsPVzaNQFyUCoWbbBl0J
         9If9Bn+4Cf49RtVGmBozVt698ebZYiZ7RXUtiqDbvqik1qTEFW8q1KqMt+VFi73Z+pNK
         alWmtK/btyXms1TExTHWq2V2FblENeAU/KDE0I5WcBrR7tXVki5XmSQ7hwR5Zm/XSAn+
         +Zp71gBgspyoOlhNJZQNpiZTMhpPP4MKtR0dkotkbNa3sORZ/JvKWJtHZBVwMbx87F4d
         RJ0Owh37r4rkSVMhSolmOCGslg4YQpAafK92mwzMlQcNoQ6/JuVeieDBcZ1eHqySVRf6
         CRNg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675111; x=1797279911; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=Zhnga2aCkIxQHNPlvr7cX95EMbqesuIaOGyc2Gyb7wCSKhkhwaFQ1A/ytJS85arUC5
         1sONKV/qGf9rLngl3j1iNRlArFz3/dnnrTwrsYEudpxqoe2HJiT5Tupvh7qaBQ6oRaXo
         ssalB6LYBTa3UvZ/z+m+lotUT/gOMBUICC/j1HTF9zUs/Mm2tgSFcG/KVbW1o/Q9VHBx
         ty872vQJuOozJXTvqnnF0mpRJcbWzYJP4/BhGB+yEeeWln/ibrNonoP2S6H1xtijCYuh
         sBeMlFeHPGGM9KY7GRpFHI2tiNv3935dAnCqGCWVAXdKOGlqY399t2RpY/5pBP+gjvbR
         XbBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675111; x=1797279911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=mGAgZu7t8E+lgIjr8/Ly32XkMHLqUWkuQLr9IaI6EG2Ye1ObHDeEUyB10VQTCUStpx
         EyxFdGraU6EZ0mMamKWID7fWbqgScJIARWj1UXcaWKxdL1foNZQmywaRgTA5WDb0mvll
         +wdDodlbfcRA+MpXzkgKtlS87E/rIDJtH/uUcSkvroZ2rSjCZBtCQRFFYSG/di24dMku
         2uQimDS9u32wQ38FMBEELjLlblrFTeBRwT9rH0WpzTXxSEyjnA1L1YEM1fuwxgi03Qcw
         zFyT4NNkqmdQqLgHu9DoXii/tYqYStw6ezU4846l1NpYKUy5VfD/Foze57+hN+ERIBUk
         IxqQ==
X-Forwarded-Encrypted: i=1; AL+hErGhxED0qIzZfQYNXc9hun7TTkM9wvQzyUVFHAmIsLzxqGQvt3t6V83kO2QGQ4D0/1c4FxSjcroVyv7PR0Bw9pHD@lists.infradead.org
X-Gm-Message-State: AB4q+uFKHW2UiKQzxZArkOf8B/AXw7eDST0pWbSuOkdeyN3WjUvxhATM
	2TRdM60IKJer5a4z7zEruh6je3ZmR8i1li4zx4lMJbEXPfEwlTRFDg16TpHraQTvnvsQfcntlUj
	gQi/PPq/bMlJlZjJNCNkVI7R8C8Hbl68=
X-Gm-Gg: AZFdTZdxCWSAreXmzNojP0fsOac2M1BlR5+Y48nDiqgUJCsno7hZ/1TCsPZAnrdzuJJ
	MIObM1ogfNYZ2A2xknzrAJfQllO7QmYOP8KGZb4xnEezy3FJ1rgJBgSiw6OXeuVPx34i51HNOvX
	G4cXLF3XliqubNIRH0S9LWkVrZpeYxL6IQV+2DFJXcAeyMcFvXpTQjwT/srKRy2koHoznrtnK7V
	24nSLIk8RWSlhg4Xev48ns2vfnwOS27M9tlynsBvI3J5zQHTyjlzX91RhBUYZ/deYjQGwb1byv3
	+PHH4PgfEChyeZJzWfpeywe0xyqigotSi2aXK7qixIAtqQ7KNWyiD3fAqvjWJ+6beko2/8//DY2
	nIeoRH4yNpuIuJAbVrTRbshKu0gtEeOZP46U1eQYok4QC0cXFNA9MjljtXOXIJhzcF0d81nKiD4
	yurSnl5ukuDh1Pd9vXUiuxEqkkyhOnFX47vMRjLxQphWigVVL1P2XRG+/4
X-Received: by 2002:a05:690c:6d08:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b660d7cb28mr52201077b3.41.1796675110907; Mon, 07 Dec 2026
 12:25:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org> <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
In-Reply-To: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:58 -0500
X-Gm-Features: Aa3M54oCXGw_XMsNmqs7nwTL9tCuGfLm37rppdwHAfFi7kauzfsly6-_667iYYM
Message-ID: <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261207_122514_012432_02F85E92 
X-CRM114-Status: GOOD (  16.65  )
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

Hi Lee,

On Mon, Dec 7, 2026 at 3:24=E2=80=AFPM Luiz Augusto von Dentz
<luiz.dentz@gmail.com> wrote:
>
> Hi Lee.
>
> On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> >
> > These issues were reported by Sashiko.
> >
> > This series addresses ten critical and high issues across Bluetooth
> > 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> > driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> > reference and device teardown serialisation, Intel PCIe ring index and
> > NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> > lookup safety, and Qualcomm memdump work cancellation.
> >
> > Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> > Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> > Cc: Alexander Aring <alex.aring@gmail.com>
> > Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com=
>
> > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> > Cc: Chris Lu <chris.lu@mediatek.com>
> > Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> > Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> > Cc: Ho-Jeong An <tedd.an@intel.com>
> > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> > Cc: Kiran K <kiran.k@intel.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-bluetooth@vger.kernel.org
> > Cc: linux-mediatek@lists.infradead.org
> > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > Cc: Marcel Holtmann <marcel@holtmann.org>
> > Cc: Matthias Brugger <matthias.bgg@gmail.com>
> > Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> > Cc: Sean Wang <sean.wang@mediatek.com>
> > Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
> >
> > Lee Jones (10):
> >   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
> >   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
> >   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
> >   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
> >   Bluetooth: 6lowpan: Unlink devices without allocation in
> >     disconnect_devices()
> >   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
> >   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
> >   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
> >   Bluetooth: hci_bcm: Avoid dereferencing freed device in
> >     bcm_device_exists()
> >   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
> >
> >  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
> >  drivers/bluetooth/btmtkuart.c    |   3 +-
> >  drivers/bluetooth/hci_bcm.c      |  22 +++--
> >  drivers/bluetooth/hci_qca.c      |   2 +
> >  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
> >  5 files changed, 120 insertions(+), 86 deletions(-)
> >
> > --
> > 2.56.1.915.g69d5ec7298-goog
>
> Sashiko flagged 2 problem with this set:

https://sashiko.dev/#/patchset/20261207154915.2417-1-lee%40kernel.org


--=20
Luiz Augusto von Dentz

