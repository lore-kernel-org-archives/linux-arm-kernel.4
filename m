Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F528606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 07:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bEEguNbm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tSOQYPM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=; b=bEEguNbmtJkmSIBkU/Bf89mQ+a
	DrTX3WHRDseiaRwCePVs6KQTQeHK1twLpdfY1jnf7Yjtjihfr+0j/quh23Gdsz0nGbkocea1SjW0h
	pj+btht29nXvYWTWokx09bdNCFHjsnJD5xPH6muS8Y/Gv746/jpdA/M2yCFKcxddvkvoDBmYsKAj0
	rOyW5MdqfkCRL/Px6hASUGjCLvLoZIe9o+Gu5icUYvkVxECUWBMCO86YvwQ/cRXo43sCG6SxhTPo6
	uhO7NDeXT452uQodsNQJ+tBctoP6KuTRqokWo0hNXHccwoYYYlpIa+9SAkVNXDqztv6EAHGP9axWZ
	3mBJ6QOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgztq-0000000G6Dr-0WX1;
	Fri, 25 Dec 2026 07:39:38 +0000
Received: from mail-dy2-x08.google.com ([2607:f8b0:4864:36::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgztn-0000000G6DA-1Ux9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 07:39:36 +0000
Received: by mail-dy2-x08.google.com with SMTP id 5a478bee46e88-38741546de9so1269712eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:39:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798184373; cv=none;
        d=google.com; s=arc-20260327;
        b=g3rxujdjTXxx/Xlr0GU/3zOzrHvxiUfsNN2loaNJWmXvfL7s4e3miecbnUmARmU6mY
         J6G/W/BE8ZZfzsLhpd/MDLg+Y4GBWQwJvYEXuYDajclnos3QhJjIiNFMvPkrTj1xH0W4
         Fd2UnCNJDdxdmRnbhVZnRzlsDaz+0FP9GJPJEXAr9mwP/cNrmeo/vcP/RuGYLUHStz+D
         16DEEw4v9tg318SBNYX8ZcplMDGwAMpnkT39B+p9hmbLHJ+/LZCi7aVYFy1hbEvFH+bl
         aG3uMyPXGRFi3ot2l3pxr6vIKtfLz4hUhEvMUuccIW0m/jOHFhfBiZ23WyNDGB8OHeZg
         m+DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        fh=WQMY5cqbVfblKcNJ+xD3XZnBIM88AHaYt3LbEuh47ZM=;
        b=LXdWGHU2jFWLc3gOfolsXLcPHAfYph99W26q/DqUy9z2wg8iMgwuJZnegPJ2da7Dil
         LID9qCiOnLSSesVFoxAChWofKjVH3VRhzzaKVfUqLc/RArAC73Lo6TefSBMH42wGB3gQ
         GhWyNK2ScCyc52pyHCgqO8OxYSjpXpGg0+iY9t1eVk7sZGxBU6qFKd7+2ReuaILdTo8j
         hUWtqR+NiMENsr9FeUJKiXlPqkhk3oX+071baPglZVXwQBrsqGuUaGKnlAiMA+HC4AY3
         ZleCvx/zbWMJpyc6Ls2zSv9J1Ja6sHI6g1Y6yyN1aJPiWIAnu537iq2KrmcWx8AbUmDD
         PxyQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184373; x=1798789173; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=tSOQYPM5TAAQxQACvXGx5F/mG3yYNiJEM+ymV85jf1120BdHRsUMAGLYjngz9F1i22
         6kUGEw26lrO5fjLHAayiereHQdtwTmcLBz+jNS9NFYblGudmXjcj2lRhLWcJz5Vz1Bsk
         qrFu487DlG9ClkvGd2UR2V7+HQ5t+oSIJe4tsoMsLneRspmhf8Dem7mCA7kftT2Eet67
         Fm+VUeZnKyp8vjqTHi1Cevr8aMyBPvbwFw4xKM3IzTfC5vEBJHfb02GSDRq6SYwtQxqz
         5ITap6jkR1aoJ8XgucWr2GyMvnY/hNgK59N7E8OfOniyOJtjraounz6v04PCRAbtSlM6
         MhrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184373; x=1798789173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=hXIwWXE/sNLDcvqhY+4n5E3sJ+EFQcu10vv+24KEQEEZU4+t53tYcsPiiWL1rp+sIE
         JQxpF0t35WPsF8zwlh0WQvacdZDc2sV47Ul3pAyhAPi7IeGODZuUZy/Sw5+k7BEbm+wz
         YfJz86HCGflFUYKNBbIEJ+effeisceVhkNDXMf0OBNQEayLGWC00t8eK+dxGbZW9fGEP
         jV1RL7yM2JXf97HMYklzRQQpkogKkRlRPLIopkIYs6N0JGY6wltxP/3aiAitprS1YL1A
         JlVsZHTfsp3z/5GX+bdRlRBci0sqAXW4voRXA5fArZYvZWTZmHvpzb1vEidmwbOhWMiH
         jbNg==
X-Forwarded-Encrypted: i=1; AL+hErGiPBCnGJbUtU7v5ims/PMrrMLi3YWOqv8vZusAZ+cIpWAnqQ7DpSQ3d50XkpH6bTFdGoSs4WGXllOhrsi86adW@lists.infradead.org
X-Gm-Message-State: AB4q+uEgb2Da9DxnSPwGpf67y5yxv3cl1NHTCYaH29/6qGsjxT3ZLaUR
	fQl0ooeejctSqPTNTKcx6l+Gkria7h3bFMQj8LEkIff9gXg5m/eki8LMnouXjavuuOz6jdbLqu3
	Oh5PPammLqj/Zk7AV0JB+KKvADZoCUwE=
X-Gm-Gg: AZFdTZf9qnKDddjtnGt50J0yDJYA0qo6caiZWVT7iJU4EbmDsv28CxhfX6NUPAN+vTj
	WdrwjIWrGKNqaDBqBRNngvut3U9xH+7rBnO5S3ECxnPHa9HFGBixw6Sv6SOFMswtHFE4IM7fHxJ
	knUTliiwdc61+Xed6QWS20Ffor9bBEALywUxrbRxaTnHOzj7v2bU3LZ6a4B7+1wkMBX/7hzxIkV
	M39cXC6OJtLMIWL1ZSSOPXaKIEkJn6y2hYq/Im86dVuC0BYDVCPHVVcsa4kXEo0ldm/1+EsLrER
	8ENdb8rDvGoQyxKIccZdB/jzeBpLgV+D/ntLdAPKeUSyjPXsiCyNdswZ8hCse7nhr0vva+Lkocx
	9Vs/vw1bG4qG78MZF+dEVp2HGkaseV+CWoX+6E0O2jBvatjXnI7hBzAjaNfBEM+MI/06L6ACPkq
	EBIWM4wyq7HyUwUu/kQIGOqe9E+Pa5BnEiYJz5Z90bpcypJQ==
X-Received: by 2002:a05:7022:29c:20b0:1b2:366a:e7d1 with SMTP id
 a92af1059eb24-1c9b837494bmr10390377c88.32.1798184372557; Thu, 24 Dec 2026
 23:39:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225023530.75263-1-cnfourt@gmail.com>
In-Reply-To: <20261225023530.75263-1-cnfourt@gmail.com>
From: Mark Anthony Agarro <markanthonyagarro@gmail.com>
Date: Fri, 25 Dec 2026 02:39:20 -0500
X-Gm-Features: Aa3M54qeEsxyTp9ai9d5qGRywpQcIMKjv8br2s0bh0OsoGcDzQrzVDndZ_F-8Ik
Message-ID: <CAD-8RTCb2hCYLNaPGnAedwuFqfE2YFjHEwpEKvVkAaxTXxZBCA@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7921: fix use-after-free in CSA worker
To: linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_233935_415436_E45AE2ED 
X-CRM114-Status: GOOD (  29.65  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I exercised this on MT7921-family hardware (MT7922 / mt7921e) via the
morrownr/mt76 out-of-tree build (same driver code), kernel 7.4.0-rc4.

With the patch applied I triggered an in-place channel switch from the AP.
The station followed it with no deauth and the same BSSID (i.e. a real
channel switch, not a reconnect):

before:
# iw dev wlp7s0 info | grep channel
channel 85 (6375 MHz), width: 160 MHz, center1: 6345 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6375.0
signal: -34 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

after:
# iw dev wlp7s0 info | grep channel
channel 169 (6795 MHz), width: 160 MHz, center1: 6825 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6795.0
signal: -40 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

dmesg was cleared before the switch; across the switch the driver logged
nothing and there was no splat:

# dmesg -C ; <AP channel change> ; dmesg | \
grep -ciE 'WARNING|KASAN|BUG:|call trace|use-after|refcount'
0

AP side (hostapd on the station's VAP) issued the switch:

wifi2ap13: IEEE 802.11 driver had channel switch:
iface->freq=6375, freq=6795, ht=1, ... cf1=6745
wifi2ap13: CTRL-EVENT-CHANNEL-SWITCH freq=6795 ht_enabled=1
ch_offset=1 ch_width=320 MHz cf1=6745 cf2=0 is_dfs0=0 dfs=0

and its station table kept the same entry (association time continuous,
not reset), confirming the client rode the switch rather than
reassociating:

# wlanconfig wifi2ap13 list sta
ADDR AID CHAN ... ASSOCTIME ...
ac:f2:3c:7e:09:bd 1 169 ... 00:06:28 ...

So the added mt7921_add_chanctx()/mt7921_remove_chanctx() mutex did not
deadlock on the connect or channel-switch paths, and mt7921_csa_work()
completed cleanly.

Caveat: this is a single switch on a non-KASAN kernel, so I did not force
the concurrent-teardown window the patch addresses -- it confirms the CSA
path runs cleanly with the fix rather than reproducing the race itself.

Tested-by: Mark Anthony Agarro <markanthonyagarro@gmail.com>

On Thu, Dec 24, 2026 09:35 PM, Gris Ge <cnfourt@gmail.com> wrote:
>
> `mt7921_csa_work()` reads `dev->new_ctx` under `dev->mt76.mutex`, but
> `mt7921_add_chanctx()` and `mt7921_remove_chanctx()` update the pointer
> without holding that mutex. The worker therefore races with a concurrent
> teardown: mac80211 frees the reserved channel context (calling
> `drv_remove_chanctx()`) before `drv_abort_channel_switch()` cancels the
> worker, so it can use a context that was just cleared and freed.
>
> `mt7921_channel_switch_rx_beacon()` is serialized with the writers by the
> wiphy mutex; the worker is not.
>
> Protect `dev->new_ctx` with `dev->mt76.mutex` in add_chanctx() and
> remove_chanctx(), and validate it under the lock in `mt7921_csa_work()`.
> Keep a local pointer so the context can neither become NULL nor be freed
> while it is being used.
>
> `mt76_connac_mcu_uni_set_chctx()` tolerates a NULL context by falling
> back to the current phy chandef, so this race does not always crash, but
> it can still dereference a freed context and silently program the wrong
> channel.
>
> Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
> Cc: stable@vger.kernel.org # 6.14+
> Signed-off-by: Gris Ge <cnfourt@gmail.com>
> ---
> Compile-tested only; I do not have MT7921 hardware to exercise the CSA path.
> Reference: https://lore.kernel.org/linux-wireless/20261025140123.12056-1-cnfourt@gmail.com/
>
>  drivers/net/wireless/mediatek/mt76/mt7921/main.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> index 9b13e9c25cf3..6a575a2763f0 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> @@ -1394,7 +1394,10 @@ mt7921_add_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         dev->new_ctx = ctx;
> +       mutex_unlock(&dev->mt76.mutex);
> +
>         return 0;
>  }
>
> @@ -1404,8 +1407,10 @@ mt7921_remove_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         if (dev->new_ctx == ctx)
>                 dev->new_ctx = NULL;
> +       mutex_unlock(&dev->mt76.mutex);
>  }
>
>  static void
> @@ -1501,6 +1506,7 @@ static int mt7921_switch_vif_chanctx(struct ieee80211_hw *hw,
>
>  void mt7921_csa_work(struct work_struct *work)
>  {
> +       struct ieee80211_chanctx_conf *ctx;
>         struct mt792x_vif *mvif;
>         struct mt792x_dev *dev;
>         struct ieee80211_vif *vif;
> @@ -1512,8 +1518,14 @@ void mt7921_csa_work(struct work_struct *work)
>         vif = container_of((void *)mvif, struct ieee80211_vif, drv_priv);
>
>         mt792x_mutex_acquire(dev);
> +       ctx = dev->new_ctx;
> +       if (!ctx) {
> +               mt792x_mutex_release(dev);
> +               return;
> +       }
> +
>         ret = mt76_connac_mcu_uni_set_chctx(mvif->phy->mt76, &mvif->bss_conf.mt76,
> -                                           dev->new_ctx);
> +                                           ctx);
>         mt792x_mutex_release(dev);
>
>         ieee80211_chswitch_done(vif, !ret, 0);
> --
> 2.98.0
>

